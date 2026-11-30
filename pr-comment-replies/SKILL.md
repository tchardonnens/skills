---
name: pr-comment-replies
description: Reply to review notes and normal comments on the user's GitHub pull requests. Use when asked to read, draft, or post PR comments.
---

# PR Comment Replies

## Style

- Keep each reply to one or two short lines.
- Use plain words and short sentences.
- Never use an em dash.
- Answer the main point first.
- Stay kind and direct.
- Skip greetings, filler, and long thanks.
- Match the language used by the user.

## Before Writing

- Read the full thread and the code it points to.
- Do not change code unless the user asks.
- Do not say a fix or test is done unless it was checked.
- If the target comment is not clear, ask which one.

## Write the Reply

- If a change was made, say what changed in plain words.
- If it is a question, give the answer first.
- If you disagree, give the short reason and a next step.
- For many comments, write one reply for each thread.

## Post the Reply

- If the user asks for a draft, show it but do not post it.
- If the user asks to reply, answer, post, or comment, post it without asking again.
- Use the `gh` CLI first to read and post GitHub PR comments.
- Use `gh pr view`, `gh pr diff`, and `gh api` to find review comments and threads.
- Use `gh api` with the PR and comment IDs for inline replies. Use `gh pr comment` for normal PR comments.
- If `gh` is unavailable or cannot post, fall back to `get_diff_threads` and `save_diff_comment`.
- Check through the same surface that the new comment appears after posting.
- Do not close a thread unless the user asks.
