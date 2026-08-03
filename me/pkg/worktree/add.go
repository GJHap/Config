package worktree

import (
	"os"
	"os/exec"
	"path"
	"path/filepath"
)

func createGitWorktree(repoPath string, worktreePath string, baseBranch string) error {
	branchName := filepath.Base(worktreePath)
	cmd := exec.Command("git", "worktree", "add", "-b", branchName, worktreePath, baseBranch)
	cmd.Dir = repoPath

	return cmd.Run()
}

type WorktreeLink struct {
	Source         string
	WorktreeTarget string
}
type WorktreeLinks = []WorktreeLink

func linkFiles(worktreePath string, links WorktreeLinks) error {
	for _, link := range links {
		target := path.Join(worktreePath, link.WorktreeTarget)

		err := os.Symlink(link.Source, target)
		if err != nil {
			return err
		}
	}

	return nil
}

func Add(repoPath string, worktreePath string, baseBranch string, links WorktreeLinks) error {
	err := createGitWorktree(repoPath, worktreePath, baseBranch)
	if err != nil {
		return err
	}

	return linkFiles(worktreePath, links)
}
