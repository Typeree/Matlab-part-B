function MainMenu()
fprintf('Hello welcome to the Main Menu please slect your next action\n');

Choice = input('To Sign up press 1, to Sign in press 2: ');

if Choice == 1
    SIgnUp();
elseif Choice == 2
    Login();
else
    fprintf('please select a valid choice');
end

end