-- Ensure admin role for floq.gigs@gmail.com
INSERT INTO public.user_roles (user_id, role)
SELECT id, 'admin'::public.app_role FROM auth.users WHERE email = 'floq.gigs@gmail.com'
ON CONFLICT (user_id, role) DO NOTHING;
