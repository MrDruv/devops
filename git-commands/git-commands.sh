echo "============================="
echo "Git basics & branching"
echo "============================="

echo "1.Setup & Repo Initialization"

echo "
git config --global user.name "Mrdruv"
git config --global user.email "druv0806@gmail.com"
git init myproject && cd myproject
echo "Hello DevOps" > readme.md
git add readme.md
git commit -m "Initial commit"
"
echo "------------------------------"
echo "2.Branching & Merging"

echo "
git branch feature-x
git switch feature-x   # or git checkout feature-x
echo "New feature" > feature.txt
git add feature.txt
git commit -m "Add feature X"
git switch main
git merge feature-x
"

echo "------------------------------"
echo "3.Remote repositories"
echo "
git remote add origin https://github.com/Mrdruv/devops.git
git branch -M main
git push -u origin main
"

echo "------------------------------"
echo "4.Rebase & cherry-pick"
echo "
git switch feature-x
git rebase main
git cherry-pick <commit-hash>
"
echo "------------------------------"
echo "5.Undo mistakes"
echo "
git reset --hard HEAD~1   # remove last commit
git revert <commit-hash>  # undo safely
git checkout -- readme.md # discard changes

"
