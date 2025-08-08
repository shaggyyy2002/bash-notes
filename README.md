# Shell Scripting

## What is Shell Scripting
- Shell scripting consits of a set of commands to perform a task. 
- All the commands executes sequentially. 
- Some tasks like text manipulations, program execution, user interaction, automation of tasks etc.

## What is Shebang (#!/bin/bash)?
- We use SheBang, to tell our OS, which shell to use to execute the file.
  - sh
  - fish
  - csh
  - ksh
  - bash
  - zsh
- To check your shell you can use `echo $0`.

## Running Your Script
- To run your file you need to set a `rwx` permission.
- To check if the file has the permissions use `ls -ltr`.
- eg. -rwxr--r--  1 nitingouda  staff   54 Aug  4 20:48 01_basic.sh
- Here we have the `rwxr` permission, meaning we can execute it, if we didn't we would have needed to change the permission. 
- **To execute without permissions:** `<shellName> <filename>` ie. `bash 01_basic.sh`
- **To execute with permissions:** `chmod u+x 01_basic.sh`

## Comments
- to use a single line comment you can use: `# This is a single line comment`
- For multiline comment: ` <<comment ... Your text here ...  comment`

## Variables
- Varibales are like a container which holds your value
- Using a variable we can save a hardcoded value or an output of a command
- **Syntax:** 
  - var_name=value
  - var_name=$(hostname)
  - echo "var_name"

## Constant Variable
- Once defined a variable it cant be changed in the whole script
- To do this use: `readonly varName = "HI"`
- If someone tries to change, the variable, they would get an error while executing

## Arrays
- Arrays are Data Structures, we use it when if we want to store multiple data in sequential order without having to create multiple variables.
- eg. `Arr=(1 2 3 "Hello World" 4 5)`
- To get values: `echo "${Arr[0]}"` or `echo "${Arr[1]}"` or to print all use `echo "${Arr[*]}"`
- In Bash we seprate by `space` and not by `,`, also it can have `int`, `string` or `char` etc..

### Length of Array
- To find the number of values in Array we use `echo "${#Arr[*]}`.
- Using `#` before the Variable, will get you the length.

### Get Specific Values from the Array
- To get a specific value from the array we use `echo "${Arr[*]:1}`.
  - This will give you every element from `index 1`
- If we wanted to get a range we would use `echo "${Arr[*]:1:3}`.
  - This will give you from `index 1` to `index 3`

### Update an Array
- To add more Array we can use `Arr+=(5 6 7 8)`
  - Will give 

## Key-Value Pair Array
- Key Value pair is important for saving values with a key inside an array which makes it easier to retrieve later.
  - declare -A myArray
  - myArray=( [name]=Nitin [age]=24 [city]=Mumbai )
  - echo "${myArray[name]}"
- This only work on Bash 4+ & not on v3 Bash, which is default in MacOS. So to use on MacOS, you need to change the SheBang line. `#! /opt/homebrew/bin/bash` or wherever you install the newer bash

## String Operations
- To count the number of words we use:    `echo ${#Arr}`
- To make all the words uppercase we use: `echo ${Arr^^}`
- To make all the words lowercase we use: `echo ${Arr,,}`
- To replace a word in a string we use: 
  - `replaced=${myVar/<word-to-replace>/<word-replaced-by>}`, then print `replaced`.
- To slice a string we can use: `echo "${Arr:4:5}"`

## User Input
- To take user input we use `read` keyword. 
  - `read <varName>` -> Inside terminal it will wait for your input & then complete
  - `read -p "What is your Name: " NAME` -> This will print the message along with the read variable & userInput.

## Arithmethic Operations
- To do any type or arithmethic operation we need to use a `let` command
- We could also do without using `let`, by doing `$((a++))` or `$((a=5*10))`
  - eg ./08_arithmethic.sh

## if-elif
- We use if-elif when we want to make decisions based on conditions.
- Make sure to give space between brackets `[[.. here..]]` (dots represent blank space).
- **Syntax:**  
  ```sh
  if [[ condition ]]; then 
  elif 
   echo "some condition"
  else 
    echo "some condition"  
  fi  
  ```
- For defining conditon we could use various operators like
  -  Eqaul : `-eq` or `==`
  -  Greater than or Equal to: `-ge`
  -  Less than or Equal to: `le`
  -  Not Equal: `-ne` or `!=`
  -  Greater than: `-gt`
  -  Less than: `-lt`

## Case
- You want to check one variable against multiple patterns or values
- Your if-elif chain is getting too long or messy
- **Syntax:**  
  ```sh
    case $someVar in
      a) date;;
      b) ls;;
      *) echo "Not a Valid Input"
    esac  
  ```

## Logical Operators (&& , ||)
- `condition1 && condition2` :  If both are true then `true or false`.
- `condition1 || condition2` : If anyone true then `true`.

## Loops
- We use loops when we want to run a block of code for number of times in the same execution.

### for loops
- Use a for loop when you need to do the same thing multiple times, just with slightly different data each time.
- **Syntax:**
  ```sh
    for i in 1 2 3 4 5
    do 
      echo "The number is: $i"
    done  
  ``` 
### while loops
- While loops keep on running, until your condition is met.
- **Syntax:**
  ```sh
    while [ condition ]
    do 
      echo something
    done  
  ```
### infinte loops
- Infinite loop is used to keep a program running for infinite without any condition.
- **Syntax:**
  ```sh
    while true
    do 
      echo something
    done
  ```

## Functions
- Block of code which performs some task and run when called.
- Can be reused many times in our program, which lessens our line of code.
- We can passarguments to the method.
- **Syntax:**
  ```sh
    function myfunc {
        echo "HI"
    }
    myfunc  # to call the fucntion
  ```
OR
  ```sh
    myfunc() {
      echo "hello world"
    }
    myfunc
  ```

## Arguments passing
- We use Argument passing to make scripts reusable, dynamic, and more useful instead of hardcoding everything.
- We use Args passing when the script is for automation, scripts calling scripts, or CLI-style tools.
- **Syntax:**
  ```sh
  echo "1st Arg: $1"
  echo "2nd Arg: $1"
  echo "All the args are: $@"
  echo "No of args are: $#"
  echo "Exit Status: $?" #400, 200, 404
  ```
- Running the file ./<filename> 2 3
- the `2` gets assigned to $1 & `3` gets assigned to $2
- to get all the args use: `$@` && to get no of args use: `$#`
- eg. `cp source.txt destination.txt`. this comand uses args passing

## BASH Varibales
- `RANDON`: A random integer between 0 and 32767 is generated. eg `echo $RANDOM` (random passwd generator)
- `UID`: UserID of the user logged in. If `$UID=0` its a root user.

## Redirection in Scripts
- `>`: Writes in the while, overwriting everything else in the file 
- `>>`: Add the new line to the file, without overwriting

## What is /dev/null?
- In case you dont wanna print an output of a command or a terminal or write in a file, we can redirect it to `/dev/null`.
- eg. cd /root &> /dev/null
- If you want to print the name of the script, we can use: ${0}.

## Log Messages
- We can log the output in `/var/log/messages` folder
- To use it just add `logger` in front.
- eg. `logger "Hey Buddy"`

## Debug Scripts
- To debug scripts, in the bash file add `set -x`. 
- When you run, you will see all the steps running & if there's an issue it will print it out.
- eg.
  ```log
    + ping -c 1 www.google
    ping: cannot resolve www.google: Unknown host
    + echo 'Logs recorded succesfully'
    Logs recorded succesfully
  ```
- We can also use `set -e` to exit out file when the command fails.

### Running Script in background
- To run any script in the background, we use `nohup ./<scriptname> &`
- All the output will be stored in `nohup.out`

## Automate Script

### Using `at`
- We use `at` command if we are scheduling anything for one time use.
- **Syntax:**
  ```sh
    at 23:01 PM <date>
    at> /Users/nitingouda/Desktop/Bash-Notes/Code/24_saveLogs.sh
    job 7 at Sat Aug  9 09:00:00 2025
  ```
- To view all the jobs scedules, use `atq`
- To remove jobs, use `atrm <id>`  

### Using `crontab`
- We use crontab, if we want to repeat something repeatedly over set period of time.
- To check the existing job use: `crontab -l`
- To add a new job use:  `crontab -e`, this will open a vi editor
- **Syntax:**
  ```sh
    * * * * * cd <filedir> && ./<script.sh>
  ```
- each star represents time. from left hand side, it goes:
  - min (0 -59)
  - hour (0 - 23)
  - day of month (1 - 31)
  - month (1 - 12)
  - day of week (0-6) Sunday is Zero  
- This could be difficult to use, so use [crontab helper](https://crontab.guru)