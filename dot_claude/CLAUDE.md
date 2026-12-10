# Global instructions

## Git worktrees

- Do all work in a git worktree, never directly in the main checkout. Before making changes in a repo, create a worktree on a new branch and work there.
- After the work on a worktree is finished and its branch has been merged into the default branch (main/master), remove the worktree (`git worktree remove <path>`) and delete the merged branch.
