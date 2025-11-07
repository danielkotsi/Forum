delete from posts where id=='3e3e9378-95c2-4ce5-9bb0-580b9d5d9d5b' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='created post' and post_id=='3e3e9378-95c2-4ce5-9bb0-580b9d5d9d5b'
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('401ed19d-116b-4347-b4d4-fe32f3ea7e79','sdth','aetheqg','b52f2e16-4bde-47c1-b288-cc07eab180d5','null', datetime(1762450528, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','created post','401ed19d-116b-4347-b4d4-fe32f3ea7e79',datetime(1762450528, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('c83887c7-69da-40a0-a5b5-c3a7b1345b36','sgth','b52f2e16-4bde-47c1-b288-cc07eab180d5','401ed19d-116b-4347-b4d4-fe32f3ea7e79','2025-11-06 17:35:32.894110763 +0000 UTC m=+73.320356755');
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','commented on post','c83887c7-69da-40a0-a5b5-c3a7b1345b36',datetime(1762450532, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','c83887c7-69da-40a0-a5b5-c3a7b1345b36',true,false);
insert into notifications(user_uuid,action,post_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','c83887c7-69da-40a0-a5b5-c3a7b1345b36',false);
DELETE FROM sessions WHERE cookie = 'ffbc262e-b393-478c-bfdd-e65a5a863179';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','1aac7440-4b9c-40de-871a-bb4a19c49ba2','2025-11-06 19:13:41.736350268 +0000 UTC m=+15.117270886','2025-11-06 19:43:41.736350268 +0000 UTC m=+1815.117270886','2025-11-06 20:13:41.736350268 +0000 UTC m=+3615.117270886');
DELETE FROM sessions WHERE cookie = 'cdcd8168-a92d-4e88-9b9a-c6e13e682e0a';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('b52f2e16-4bde-47c1-b288-cc07eab180d5','6716c8d6-a36f-49de-9ab5-198179eb5b2e','2025-11-06 19:13:54.013240619 +0000 UTC m=+27.394161243','2025-11-06 19:43:54.013240619 +0000 UTC m=+1827.394161243','2025-11-06 20:13:54.013240619 +0000 UTC m=+3627.394161243');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('3a4b3036-62c3-4977-a6ee-9f9c7eb2ce36','gsergh','aerth','b52f2e16-4bde-47c1-b288-cc07eab180d5','null', datetime(1762456439, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','created post','3a4b3036-62c3-4977-a6ee-9f9c7eb2ce36',datetime(1762456439, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('738dccf1-fe8d-4f91-8fcb-e310cf608ca3','sdfbhgawet','b52f2e16-4bde-47c1-b288-cc07eab180d5','3a4b3036-62c3-4977-a6ee-9f9c7eb2ce36','2025-11-06 19:14:02.820760816 +0000 UTC m=+36.201681452');
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','commented on post','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',datetime(1762456442, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',true,false);
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',datetime(1762456444, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false);
delete from reactions where comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked your comment' and post_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked comment' and comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',datetime(1762456480, 'unixepoch'));
delete from reactions where comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your comment' and post_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',datetime(1762456481, 'unixepoch'));
delete from reactions where comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked your comment' and post_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked comment' and comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',datetime(1762456482, 'unixepoch'));
delete from reactions where comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your comment' and post_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='738dccf1-fe8d-4f91-8fcb-e310cf608ca3'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','738dccf1-fe8d-4f91-8fcb-e310cf608ca3',datetime(1762456483, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('13835e42-530d-47bb-83e8-1309ed35d4fb','sdth','sdth','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762456493, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','13835e42-530d-47bb-83e8-1309ed35d4fb',datetime(1762456493, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('f2f54c56-c36c-482b-98d0-a84b6ffdbe12','saeth','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','13835e42-530d-47bb-83e8-1309ed35d4fb','2025-11-06 19:14:56.624527842 +0000 UTC m=+21.129461507');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',datetime(1762456496, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked your comment','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',false);
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked comment','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',datetime(1762456505, 'unixepoch'));
insert into reactions (user_uuid,post_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','13835e42-530d-47bb-83e8-1309ed35d4fb',true,false);
insert into notifications(user_uuid,action,post_id,seen) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked your post','13835e42-530d-47bb-83e8-1309ed35d4fb',false);
insert into activities(user_uuid,action,post_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','liked post','13835e42-530d-47bb-83e8-1309ed35d4fb',datetime(1762456632, 'unixepoch'));
delete from reactions where comment_id=='f2f54c56-c36c-482b-98d0-a84b6ffdbe12' and user_uuid='b52f2e16-4bde-47c1-b288-cc07eab180d5';
delete from notifications where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='liked your comment' and post_id=='f2f54c56-c36c-482b-98d0-a84b6ffdbe12';
delete from activities where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='liked comment' and comment_id=='f2f54c56-c36c-482b-98d0-a84b6ffdbe12'
insert into reactions (user_uuid,comment_id,like,dislike) values ('b52f2e16-4bde-47c1-b288-cc07eab180d5','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','disliked your comment','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',false);
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','disliked comment','f2f54c56-c36c-482b-98d0-a84b6ffdbe12',datetime(1762456698, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('1a05a988-c986-4e07-82dd-f3e6dae3d5f7','aerhy','aserhy','b52f2e16-4bde-47c1-b288-cc07eab180d5','null', datetime(1762456729, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','created post','1a05a988-c986-4e07-82dd-f3e6dae3d5f7',datetime(1762456729, 'unixepoch'));
insert into comments(id,content,user_uuid,post_id,created_at) values('cea6a388-27ba-4ecd-a02d-a169b1cead97','gsethqwetnhb','b52f2e16-4bde-47c1-b288-cc07eab180d5','1a05a988-c986-4e07-82dd-f3e6dae3d5f7','2025-11-06 19:18:53.125728289 +0000 UTC m=+38.060470834');
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','commented on post','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456733, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456744, 'unixepoch'));
delete from reactions where comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked your comment' and post_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456774, 'unixepoch'));
delete from reactions where comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your comment' and post_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456886, 'unixepoch'));
delete from reactions where comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456907, 'unixepoch'));
delete from reactions where comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked your comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456913, 'unixepoch'));
delete from reactions where comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456935, 'unixepoch'));
delete from reactions where comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from notifications where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked your comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='disliked comment' and comment_id=='cea6a388-27ba-4ecd-a02d-a169b1cead97'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','cea6a388-27ba-4ecd-a02d-a169b1cead97',true,false);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked your comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','cea6a388-27ba-4ecd-a02d-a169b1cead97',datetime(1762456941, 'unixepoch'));
delete from posts where id=='1a05a988-c986-4e07-82dd-f3e6dae3d5f7' and user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5'
delete from activities where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='created post' and post_id=='1a05a988-c986-4e07-82dd-f3e6dae3d5f7'
delete from posts where id=='13835e42-530d-47bb-83e8-1309ed35d4fb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='created post' and post_id=='13835e42-530d-47bb-83e8-1309ed35d4fb'
delete from posts where id=='3a4b3036-62c3-4977-a6ee-9f9c7eb2ce36' and user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5'
delete from activities where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='created post' and post_id=='3a4b3036-62c3-4977-a6ee-9f9c7eb2ce36'
delete from posts where id=='401ed19d-116b-4347-b4d4-fe32f3ea7e79' and user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5'
delete from activities where user_uuid=='b52f2e16-4bde-47c1-b288-cc07eab180d5' and action=='created post' and post_id=='401ed19d-116b-4347-b4d4-fe32f3ea7e79'
DELETE FROM sessions WHERE cookie = '1aac7440-4b9c-40de-871a-bb4a19c49ba2';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','e90109ef-01f8-4a02-bead-dfb5f68ca994','2025-11-06 19:26:51.801996239 +0000 UTC m=+336.441682985','2025-11-06 19:56:51.801996239 +0000 UTC m=+2136.441682985','2025-11-06 20:26:51.801996239 +0000 UTC m=+3936.441682985');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('04907e29-82c3-4e36-b054-4807d9d8f71a','awrhqa','astehag','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762457219, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','04907e29-82c3-4e36-b054-4807d9d8f71a',datetime(1762457219, 'unixepoch'));
update posts set title='awrhqa',content='astehag', created_at=1762457223 where id=='04907e29-82c3-4e36-b054-4807d9d8f71a' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='04907e29-82c3-4e36-b054-4807d9d8f71a'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','04907e29-82c3-4e36-b054-4807d9d8f71a',datetime(1762457223, 'unixepoch'));
update posts set title='awrhqa',content='astehag', created_at=1762457227 where id=='04907e29-82c3-4e36-b054-4807d9d8f71a' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='04907e29-82c3-4e36-b054-4807d9d8f71a'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','04907e29-82c3-4e36-b054-4807d9d8f71a',datetime(1762457227, 'unixepoch'));
update posts set title='awrhqa',content='astehag', created_at=1762457232 where id=='04907e29-82c3-4e36-b054-4807d9d8f71a' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='04907e29-82c3-4e36-b054-4807d9d8f71a'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','04907e29-82c3-4e36-b054-4807d9d8f71a',datetime(1762457232, 'unixepoch'));
update posts set title='awrhqa',content='astehag', created_at=1762457241 where id=='04907e29-82c3-4e36-b054-4807d9d8f71a' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='04907e29-82c3-4e36-b054-4807d9d8f71a'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','04907e29-82c3-4e36-b054-4807d9d8f71a',datetime(1762457241, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('2d18b84a-4eb5-4fcb-ba72-2c32c3ea276c','dryh','sfryjw','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762457252, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','2d18b84a-4eb5-4fcb-ba72-2c32c3ea276c',datetime(1762457252, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('b6d7a798-34d5-4719-812d-144d814266b7','afr','arfhg','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762457359, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','b6d7a798-34d5-4719-812d-144d814266b7',datetime(1762457359, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('6ce2e162-efa4-480f-ba09-e7d0682fe982','asrgh','awrgh','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762457525, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','6ce2e162-efa4-480f-ba09-e7d0682fe982',datetime(1762457525, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('30ab37d5-8491-4ab3-92be-7706d28403c0','adtrh','aerh','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762457576, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','30ab37d5-8491-4ab3-92be-7706d28403c0',datetime(1762457576, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('49531461-b218-4818-be59-2159632c317f','ASDERG','ASRH','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762457951, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','49531461-b218-4818-be59-2159632c317f',datetime(1762457951, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'e90109ef-01f8-4a02-bead-dfb5f68ca994';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','1df0a2ba-d8da-47f3-ad20-955b6d62c2b1','2025-11-06 19:46:01.023566741 +0000 UTC m=+18.060011185','2025-11-06 20:16:01.023566741 +0000 UTC m=+1818.060011185','2025-11-06 20:26:51.801996239 +0000 UTC');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('35b478f3-ec04-4fef-9a81-b39e973cdddc','asdfrh','asrgh','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762458364, 'unixepoch'));
insert into post_categories (post_id,category_id) values('35b478f3-ec04-4fef-9a81-b39e973cdddc',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','35b478f3-ec04-4fef-9a81-b39e973cdddc',datetime(1762458364, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '1df0a2ba-d8da-47f3-ad20-955b6d62c2b1';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','1d7e1571-4d84-4b22-92f9-f7e0cf5f2f8d','2025-11-06 20:25:58.825992861 +0000 UTC m=+1812.349046225','2025-11-06 20:55:58.825992861 +0000 UTC m=+3612.349046225','2025-11-06 21:25:58.825992861 +0000 UTC m=+5412.349046225');
insert into comments(id,content,user_uuid,post_id,created_at) values('466ef836-aaab-4fc3-af41-ffde9a61c3be','sdfrbgqwertfbh','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','35b478f3-ec04-4fef-9a81-b39e973cdddc','2025-11-06 20:26:02.365686422 +0000 UTC m=+1815.888739800');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','466ef836-aaab-4fc3-af41-ffde9a61c3be',datetime(1762460762, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '1d7e1571-4d84-4b22-92f9-f7e0cf5f2f8d';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','fd7fd069-4442-4475-ac7f-bdf128d96633','2025-11-06 20:46:15.568708559 +0000 UTC m=+3029.091761918','2025-11-06 21:16:15.568708559 +0000 UTC m=+4829.091761918','2025-11-06 21:25:58.825992861 +0000 UTC');
delete from posts where id=='35b478f3-ec04-4fef-9a81-b39e973cdddc' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='created post' and post_id=='35b478f3-ec04-4fef-9a81-b39e973cdddc'
DELETE FROM sessions WHERE cookie = 'fd7fd069-4442-4475-ac7f-bdf128d96633';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','8c317ca7-025f-4e1a-8139-507e9efe7399','2025-11-06 21:15:50.772392778 +0000 UTC m=+4804.295446140','2025-11-06 21:45:50.772392778 +0000 UTC m=+6604.295446140','2025-11-06 21:25:58.825992861 +0000 UTC');
insert into comments(id,content,user_uuid,post_id,created_at) values('693f00ff-40c7-403a-9868-73aea9aab8b3','hello','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','49531461-b218-4818-be59-2159632c317f','2025-11-06 21:15:55.725350027 +0000 UTC m=+4809.248403394');
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','commented on post','693f00ff-40c7-403a-9868-73aea9aab8b3',datetime(1762463755, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '8c317ca7-025f-4e1a-8139-507e9efe7399';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','ee2ef945-ade0-4c0a-be32-6454f914d86c','2025-11-06 21:40:27.714788437 +0000 UTC m=+6281.237841797','2025-11-06 22:10:27.714788437 +0000 UTC m=+8081.237841797','2025-11-06 22:40:27.714788437 +0000 UTC m=+9881.237841797');
DELETE FROM sessions WHERE cookie = 'ee2ef945-ade0-4c0a-be32-6454f914d86c';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','984d2eac-a3e2-4772-8956-96b7ee6eb834','2025-11-07 12:31:38.167484827 +0000 UTC m=+70.714857019','2025-11-07 13:01:38.167484827 +0000 UTC m=+1870.714857019','2025-11-07 13:31:38.167484827 +0000 UTC m=+3670.714857019');
DELETE FROM sessions WHERE cookie = '984d2eac-a3e2-4772-8956-96b7ee6eb834';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','04d33dcc-6322-474c-b84e-1525dcbeb3cf','2025-11-07 13:36:25.126605576 +0000 UTC m=+3957.673977773','2025-11-07 14:06:25.126605576 +0000 UTC m=+5757.673977773','2025-11-07 14:36:25.126605576 +0000 UTC m=+7557.673977773');
DELETE FROM sessions WHERE cookie = '04d33dcc-6322-474c-b84e-1525dcbeb3cf';
DELETE FROM sessions WHERE cookie = '6716c8d6-a36f-49de-9ab5-198179eb5b2e';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('b52f2e16-4bde-47c1-b288-cc07eab180d5','72d13ca5-96c7-4be8-91a6-4c93a6d48880','2025-11-07 13:37:27.973009232 +0000 UTC m=+4020.520381430','2025-11-07 14:07:27.973009232 +0000 UTC m=+5820.520381430','2025-11-07 14:37:27.973009232 +0000 UTC m=+7620.520381430');
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','d271d2b7-2fc5-4737-b5cf-6ea55a8575fc','2025-11-07 13:40:01.466106002 +0000 UTC m=+4174.013478197','2025-11-07 14:10:01.466106002 +0000 UTC m=+5974.013478197','2025-11-07 14:40:01.466106002 +0000 UTC m=+7774.013478197');
DELETE FROM sessions WHERE cookie = 'd271d2b7-2fc5-4737-b5cf-6ea55a8575fc';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','b95f4e86-eeea-42f0-82d4-fcf1e3f55a6e','2025-11-07 13:40:14.574845902 +0000 UTC m=+4187.122218094','2025-11-07 14:10:14.574845902 +0000 UTC m=+5987.122218094','2025-11-07 14:40:14.574845902 +0000 UTC m=+7787.122218094');
insert into comments(id,content,user_uuid,post_id,created_at) values('79673931-2312-4a6c-9722-0ec167d2ee31','hello','b52f2e16-4bde-47c1-b288-cc07eab180d5','49531461-b218-4818-be59-2159632c317f','2025-11-07 13:40:26.40324346 +0000 UTC m=+4198.950615652');
insert into notifications(user_uuid,action,post_id,seen) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','commented on your post','49531461-b218-4818-be59-2159632c317f',false);
insert into activities(user_uuid,action,comment_id,created_at) values('b52f2e16-4bde-47c1-b288-cc07eab180d5','commented on post','79673931-2312-4a6c-9722-0ec167d2ee31',datetime(1762522826, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','693f00ff-40c7-403a-9868-73aea9aab8b3',true,false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','liked comment','693f00ff-40c7-403a-9868-73aea9aab8b3',datetime(1762522943, 'unixepoch'));
delete from reactions where comment_id=='693f00ff-40c7-403a-9868-73aea9aab8b3' and user_uuid='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3';
delete from activities where user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3' and action=='liked comment' and comment_id=='693f00ff-40c7-403a-9868-73aea9aab8b3'
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','693f00ff-40c7-403a-9868-73aea9aab8b3',false,true);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','693f00ff-40c7-403a-9868-73aea9aab8b3',datetime(1762522945, 'unixepoch'));
insert into reactions (user_uuid,comment_id,like,dislike) values ('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','79673931-2312-4a6c-9722-0ec167d2ee31',false,true);
insert into notifications(user_uuid,action,comment_id,seen) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked your comment','79673931-2312-4a6c-9722-0ec167d2ee31',false);
insert into activities(user_uuid,action,comment_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','disliked comment','79673931-2312-4a6c-9722-0ec167d2ee31',datetime(1762522946, 'unixepoch'));
update notifications set seen=true where id=='2' 
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('daa7cec4-2d40-41f1-a3ae-b5f2f7e89d48','sdbth','aerth','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762523194, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','daa7cec4-2d40-41f1-a3ae-b5f2f7e89d48',datetime(1762523194, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('c78f944a-9882-4a60-8431-c20d7ff1550d','<srhg','<asrgh','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','/postimages/doggy.png', datetime(1762523232, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','c78f944a-9882-4a60-8431-c20d7ff1550d',datetime(1762523232, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('6971b518-fe6a-4cbc-8381-888e892f811f','saeth','awerth','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762523545, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','6971b518-fe6a-4cbc-8381-888e892f811f',datetime(1762523545, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('8e068d56-b3df-468b-b9d9-00dd5ea8c681','asdh','adth','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762523620, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','8e068d56-b3df-468b-b9d9-00dd5ea8c681',datetime(1762523620, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('7865f667-4979-4bb7-855a-9a61b525a9f6','jsfgtj','xfgj','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762523647, 'unixepoch'));
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','7865f667-4979-4bb7-855a-9a61b525a9f6',datetime(1762523647, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'b95f4e86-eeea-42f0-82d4-fcf1e3f55a6e';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','b7d8921e-35ca-46ae-a127-c5101d5669e9','2025-11-07 13:55:50.023215861 +0000 UTC m=+213.977410542','2025-11-07 14:25:50.023215861 +0000 UTC m=+2013.977410542','2025-11-07 14:40:14.574845902 +0000 UTC');
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('01febf08-ded7-4744-8fd4-388bd06ff727','aetr','sdjt','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762523757, 'unixepoch'));
insert into post_categories (post_id,category_id) values('01febf08-ded7-4744-8fd4-388bd06ff727',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','01febf08-ded7-4744-8fd4-388bd06ff727',datetime(1762523757, 'unixepoch'));
INSERT INTO posts(id,title, content, user_uuid,image,created_at) VALUES('cc87c6d5-74f1-4c79-9ac9-aec322d499cb','sxfyj','xfgnj','4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','null', datetime(1762523766, 'unixepoch'));
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',4);
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',3);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','created post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762523766, 'unixepoch'));
update posts set title='sxfyj',content='xfgnj', created_at=1762523903 where id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb'
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762523903, 'unixepoch'));
update posts set title='sxfyj',content='xfgnj', created_at=1762523941 where id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb'
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',4);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762523941, 'unixepoch'));
DELETE FROM sessions WHERE cookie = 'b7d8921e-35ca-46ae-a127-c5101d5669e9';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','6a2dff82-283d-4b47-ad7e-142f65ba7c98','2025-11-07 14:27:03.706778845 +0000 UTC m=+2087.660973525','2025-11-07 14:57:03.706778845 +0000 UTC m=+3887.660973525','2025-11-07 15:27:03.706778845 +0000 UTC m=+5687.660973525');
update posts set title='sxfyj',content='hello gpapadopoulos', created_at=1762525770 where id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb'
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',4);
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',2);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762525770, 'unixepoch'));
update posts set title='new title',content='hello gpapadopoulos', created_at=1762525781 where id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb'
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',4);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762525781, 'unixepoch'));
update posts set title='new title',content='hello gpapadopoulos',image='/postimages/doggy.png', created_at=1762525807 where id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb' and user_uuid=='4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3'
delete from post_categories where post_id=='cc87c6d5-74f1-4c79-9ac9-aec322d499cb'
insert into post_categories (post_id,category_id) values('cc87c6d5-74f1-4c79-9ac9-aec322d499cb',4);
insert into activities(user_uuid,action,post_id,created_at) values('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','editted post','cc87c6d5-74f1-4c79-9ac9-aec322d499cb',datetime(1762525807, 'unixepoch'));
DELETE FROM sessions WHERE cookie = '6a2dff82-283d-4b47-ad7e-142f65ba7c98';
INSERT INTO sessions (uuid, cookie, createdAt, expiration, absoluteExpiration) VALUES('4cdd05c1-c4df-4e2a-a4b0-e7f697f292a3','1f8e39dd-9a80-4ef3-9646-0251872d1623','2025-11-07 14:42:55.046401167 +0000 UTC m=+3039.000595847','2025-11-07 15:12:55.046401167 +0000 UTC m=+4839.000595847','2025-11-07 15:27:03.706778845 +0000 UTC');
