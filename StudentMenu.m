function StudentMenu(studentID)

while true
    fprintf('Please enter your choice\n'); % Zayed if you find a faster way to do it please tell me
    fprintf('1 for viewing courses\n');
    fprintf('2 for Adding course\n');
    fprintf('3 to drop a course\n');
    fprintf('4 to View grades\n');
    fprintf('5. To exit from Menu');

    ch = input('What do you want to do: ');

    switch ch
        case 1
            ViewCourse()
        case 2
            AddCourse(studentID)
        case 3
            DropCoure(studentID)
        case 4
            ViewGrade(studentID)
        case 5 
            fprintf('Going back to Main menu\n'); % flexing on Ali with this
            for i = 5:-1:1
                fprintf('%d....\n',i)
                pause(1)
                fprintf('\b');
            end
            fprintf('\n');
            break
        otherwise
            fprintf('invalid choice try again\n');
    end
end

