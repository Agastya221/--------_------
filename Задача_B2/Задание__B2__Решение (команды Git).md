git stash push -m "Pending: junior task"
git switch main
git add .
git commit -m "Fix critical bug"
git switch feature/junior-task
git stash pop
git commit --amend -m "Updated commit message"
