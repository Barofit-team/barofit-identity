UPDATE identity.user_profiles SET weekly_workout_days = 3 WHERE weekly_workout_days = 2;
ALTER TABLE identity.user_profiles DROP CONSTRAINT ck_user_profiles_weekly_days;
ALTER TABLE identity.user_profiles ADD CONSTRAINT ck_user_profiles_weekly_days CHECK (weekly_workout_days BETWEEN 3 AND 6);
