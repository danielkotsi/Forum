Usage 
cd cmd/app
go run .


Open another terminal
cd cmd/client
go run .


to do:
-Create the create comment endpoint, front end handler is ready.


TO DO FOR SUBMIT:
-Ensure that only one session is active for a user(LETS DO THAT FOR NOW)
-the error with the session is because the new cookie when cookie is refreshed lasts for 15 minutes only although the session lasts for more 

-Block empty comment from being created

-Fix the category checkboxes. The get all stored toghether and then the categories chosen in the edit post are used as filter.
I want to make the checkboxes in the edit post to be checked based on the categories of the post.
Also the ability to choose to remove an image from the post must be given to the user.

-postbyid/ without a valid post ID error page

-error page in general

-Fix the front end for the activities and created posts and liked posts.DONE

