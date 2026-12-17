BEGIN;
CREATE TABLE users_data (
  id serial PRIMARY KEY,
  first_name text, last_name text, email text UNIQUE NOT NULL,
  gender text, phone_number text, pass_word text, activity text DEFAULT 'false'
);
CREATE TABLE chats (
  id serial PRIMARY KEY,
  email text, person text, mess_age text, file_name text, base text,
  read_status boolean DEFAULT false, sent_time timestamptz DEFAULT now()
);
CREATE TABLE room_chat (
  id serial PRIMARY KEY,
  email text, room text, mess_age text, file_name text, base text,
  sent_time timestamptz DEFAULT now()
);
COMMIT;
