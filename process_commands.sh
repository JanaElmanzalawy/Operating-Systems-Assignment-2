#!/bin/bash
# Exercises 2-4: start, stop, pause and resume a background process
echo "== Exercise 2: start a background process =="
sleep 300 &
PID=$!
jobs

echo "== Exercise 3: find it with ps =="
ps aux | grep "[s]leep 300"

echo "== Exercise 4: pause (SIGSTOP) =="
kill -STOP $PID
ps -o pid,stat,cmd -p $PID

echo "== Exercise 4: resume (SIGCONT) =="
kill -CONT $PID
ps -o pid,stat,cmd -p $PID

echo "== Exercise 3: stop it with kill =="
kill $PID
sleep 0.5
echo "Still running?"
ps -p $PID > /dev/null && echo "Yes, still running" || echo "No - process is gone."
