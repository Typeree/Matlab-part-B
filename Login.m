function Login() % This is the Login. do we do the student thing or admin first?

userDataFile = 'UserData.mat'; % opens the file

if ~isfile(userDataFile) % checks if the file exists
    disp('Please Sign up first.');
    return; 
end

loadedTable = load(userDataFile, 'Information'); % Loads table
Information = loadedTable.Information;

NameOrID = input('Enter your Username or ID: ', 's');
Lpass = input('Enter Password: ', 's');

if all(isstrprop(NameOrID, 'digit')) % if ID we turn it into numbers
    IDvalue = str2double(NameOrID);
    userIndex = [Information.ID] == IDvalue;
else
    userIndex = strcmp(Information.Name, NameOrID); % If username its string strcmp makes it case sensative
end

if ~any(userIndex)
    disp('User not found'); % user isnt in the table
    return;
end

if strcmp(Information.Password{userIndex}, Lpass) % checking the password
    username = Information.Name{userIndex};
    role = Information.Role{userIndex};
    fprintf('Login successful Welcome , %s your role is %s \n', username ,role);
else
    disp('Wrong password');
end

end