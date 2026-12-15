-- ============================================================================
-- 0003_rls_and_helpers.sql
-- Sohbet Uygulaması — Zero-Trust Row Level Security (16 Tablonun Tamamı)
-- Kural 8: RLS aktif olmayan tek bir tablo bile bırakılmaz.
-- ============================================================================

-- 1. ÖZYİNELEMESİZ RLS YARDIMCI FONKSİYONLARI (SECURITY DEFINER)
CREATE OR REPLACE FUNCTION public.is_room_member(p_room_id UUID)
RETURNS BOOLEAN
LANGUAGE SQL
SECURITY DEFINER
STABLE
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.room_members
    WHERE room_id = p_room_id AND user_id = auth.uid()
  );
$$;

CREATE OR REPLACE FUNCTION public.get_room_role(p_room_id UUID)
RETURNS public.room_role
LANGUAGE SQL
SECURITY DEFINER
STABLE
SET search_path = public
AS $$
  SELECT role FROM public.room_members
  WHERE room_id = p_room_id AND user_id = auth.uid();
$$;

CREATE OR REPLACE FUNCTION public.is_blocked_between(p_user_a UUID, p_user_b UUID)
RETURNS BOOLEAN
LANGUAGE SQL
SECURITY DEFINER
STABLE
SET search_path = public
AS $$
  SELECT EXISTS (
    SELECT 1 FROM public.blocked_users
    WHERE (blocker_id = p_user_a AND blocked_id = p_user_b)
       OR (blocker_id = p_user_b AND blocked_id = p_user_a)
  );
$$;

-- 2. TÜM 16 TABLODA RLS AKTİVASYONU
ALTER TABLE public.profiles ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_preferences ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.user_devices ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.blocked_users ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.rooms ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.room_members ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.room_member_stats ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.message_attachments ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.message_reactions ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.message_receipts ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.starred_messages ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.message_hidden_for ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.message_reminders ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.interactive_votes ENABLE ROW LEVEL SECURITY;
ALTER TABLE public.checklist_items ENABLE ROW LEVEL SECURITY;

-- 3. PROFILES POLİTİKALARI
CREATE POLICY "profiles_select_authenticated"
  ON public.profiles FOR SELECT
  TO authenticated
  USING (NOT public.is_blocked_between(auth.uid(), id));

CREATE POLICY "profiles_update_own"
  ON public.profiles FOR UPDATE
  TO authenticated
  USING (id = auth.uid())
  WITH CHECK (id = auth.uid());

-- 4. USER_PREFERENCES, USER_DEVICES, BLOCKED_USERS POLİTİKALARI
CREATE POLICY "user_preferences_own_all"
  ON public.user_preferences FOR ALL
  TO authenticated
  USING (user_id = auth.uid())
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "user_devices_own_all"
  ON public.user_devices FOR ALL
  TO authenticated
  USING (user_id = auth.uid())
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "blocked_users_own_all"
  ON public.blocked_users FOR ALL
  TO authenticated
  USING (blocker_id = auth.uid())
  WITH CHECK (blocker_id = auth.uid());

-- 5. ROOMS POLİTİKALARI
CREATE POLICY "rooms_select_member"
  ON public.rooms FOR SELECT
  TO authenticated
  USING (public.is_room_member(id) OR created_by = auth.uid());

CREATE POLICY "rooms_insert_authenticated"
  ON public.rooms FOR INSERT
  TO authenticated
  WITH CHECK (created_by = auth.uid() AND type IN ('group', 'direct', 'saved'));

CREATE POLICY "rooms_update_admin"
  ON public.rooms FOR UPDATE
  TO authenticated
  USING (public.get_room_role(id) IN ('owner', 'admin'))
  WITH CHECK (public.get_room_role(id) IN ('owner', 'admin'));

CREATE POLICY "rooms_delete_owner"
  ON public.rooms FOR DELETE
  TO authenticated
  USING (public.get_room_role(id) = 'owner' AND type = 'group');

-- 6. ROOM_MEMBERS & ROOM_MEMBER_STATS POLİTİKALARI
CREATE POLICY "room_members_select_same_room"
  ON public.room_members FOR SELECT
  TO authenticated
  USING (public.is_room_member(room_id));

CREATE POLICY "room_members_insert_admin_or_creator"
  ON public.room_members FOR INSERT
  TO authenticated
  WITH CHECK (
    public.get_room_role(room_id) IN ('owner', 'admin')
    OR (user_id = auth.uid() AND EXISTS (
      SELECT 1 FROM public.rooms r WHERE r.id = room_id AND r.created_by = auth.uid()
    ))
  );

CREATE POLICY "room_members_update_self_or_admin"
  ON public.room_members FOR UPDATE
  TO authenticated
  USING (user_id = auth.uid() OR public.get_room_role(room_id) IN ('owner', 'admin'))
  WITH CHECK (user_id = auth.uid() OR public.get_room_role(room_id) IN ('owner', 'admin'));

CREATE POLICY "room_members_delete_self_or_admin"
  ON public.room_members FOR DELETE
  TO authenticated
  USING (
    user_id = auth.uid()
    OR (public.get_room_role(room_id) = 'owner' AND role <> 'owner')
    OR (public.get_room_role(room_id) = 'admin' AND role = 'member')
  );

CREATE POLICY "room_member_stats_select_member"
  ON public.room_member_stats FOR SELECT
  TO authenticated
  USING (public.is_room_member(room_id));

-- 7. MESSAGES POLİTİKALARI (Zero-Trust: üye yalnızca odaya katıldığı andan
-- sonraki mesajları görebilir)
CREATE POLICY "messages_select_member"
  ON public.messages FOR SELECT
  TO authenticated
  USING (
    EXISTS (
      SELECT 1 FROM public.room_members rm
      WHERE rm.room_id = messages.room_id
        AND rm.user_id = auth.uid()
        AND messages.created_at >= rm.joined_at
    )
    AND (scheduled_for IS NULL OR scheduled_for <= NOW() OR sender_id = auth.uid())
    AND NOT EXISTS (
      SELECT 1 FROM public.message_hidden_for h
      WHERE h.message_id = messages.id AND h.user_id = auth.uid()
    )
  );

CREATE POLICY "messages_insert_member_respecting_announcement"
  ON public.messages FOR INSERT
  TO authenticated
  WITH CHECK (
    sender_id = auth.uid()
    AND public.is_room_member(room_id)
    AND (
      NOT (SELECT is_announcement_only FROM public.rooms WHERE id = room_id)
      OR public.get_room_role(room_id) IN ('owner', 'admin')
    )
  );

CREATE POLICY "messages_update_sender_or_admin"
  ON public.messages FOR UPDATE
  TO authenticated
  USING (sender_id = auth.uid() OR public.get_room_role(room_id) IN ('owner', 'admin'))
  WITH CHECK (sender_id = auth.uid() OR public.get_room_role(room_id) IN ('owner', 'admin'));

-- 8. ATTACHMENTS, REACTIONS, RECEIPTS, STARRED, HIDDEN, REMINDERS, VOTES, CHECKLIST
CREATE POLICY "attachments_select_member"
  ON public.message_attachments FOR SELECT
  TO authenticated
  USING (public.is_room_member(room_id));

CREATE POLICY "attachments_insert_uploader"
  ON public.message_attachments FOR INSERT
  TO authenticated
  WITH CHECK (uploader_id = auth.uid() AND public.is_room_member(room_id));

CREATE POLICY "attachments_update_member_tags"
  ON public.message_attachments FOR UPDATE
  TO authenticated
  USING (public.is_room_member(room_id))
  WITH CHECK (public.is_room_member(room_id));

CREATE POLICY "reactions_member_all"
  ON public.message_reactions FOR ALL
  TO authenticated
  USING (EXISTS (SELECT 1 FROM public.messages m WHERE m.id = message_id AND public.is_room_member(m.room_id)))
  WITH CHECK (
    user_id = auth.uid()
    AND EXISTS (SELECT 1 FROM public.messages m WHERE m.id = message_id AND public.is_room_member(m.room_id))
  );

CREATE POLICY "receipts_select_member"
  ON public.message_receipts FOR SELECT
  TO authenticated
  USING (EXISTS (SELECT 1 FROM public.messages m WHERE m.id = message_id AND public.is_room_member(m.room_id)));

CREATE POLICY "receipts_upsert_own"
  ON public.message_receipts FOR ALL
  TO authenticated
  USING (user_id = auth.uid())
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "starred_messages_own"
  ON public.starred_messages FOR ALL
  TO authenticated
  USING (user_id = auth.uid())
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "hidden_messages_own"
  ON public.message_hidden_for FOR ALL
  TO authenticated
  USING (user_id = auth.uid())
  WITH CHECK (user_id = auth.uid());

CREATE POLICY "reminders_own"
  ON public.message_reminders FOR ALL
  TO authenticated
  USING (user_id = auth.uid() AND public.is_room_member(room_id))
  WITH CHECK (user_id = auth.uid() AND public.is_room_member(room_id));

CREATE POLICY "interactive_votes_member"
  ON public.interactive_votes FOR ALL
  TO authenticated
  USING (EXISTS (SELECT 1 FROM public.messages m WHERE m.id = message_id AND public.is_room_member(m.room_id)))
  WITH CHECK (
    user_id = auth.uid()
    AND EXISTS (SELECT 1 FROM public.messages m WHERE m.id = message_id AND public.is_room_member(m.room_id))
  );

CREATE POLICY "checklist_items_member"
  ON public.checklist_items FOR ALL
  TO authenticated
  USING (EXISTS (SELECT 1 FROM public.messages m WHERE m.id = message_id AND public.is_room_member(m.room_id)))
  WITH CHECK (EXISTS (SELECT 1 FROM public.messages m WHERE m.id = message_id AND public.is_room_member(m.room_id)));
