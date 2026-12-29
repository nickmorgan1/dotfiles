# Extracting principles from past work

Work on one project at a time.

1. **Gather evidence.** Read the project's chats, commits, reverts, PR feedback, and agent instructions. The strongest signals are the user's corrections, rejected proposals, and repeated requests.
2. **Sort each pattern.** If a type, lint, or test could catch it, propose that check instead. If it is a fact about the project, it belongs in the project's docs. Only a repeated judgment call is a principle.
3. **Draft 5 to 10 candidates,** fewer when the evidence is thin. Write each as "when X conflicts with Y, choose X, because Z", and attach the quotes, commits, or threads behind it. Mark any candidate with a single piece of evidence as weak.
4. **Ask the user to accept, reject, or reword each one.** Write only accepted principles to the project's `docs/principles.md`.
5. **Promote on the second project.** When a principle is accepted in two projects, propose adding it to this skill. When a project proves a default here wrong, propose changing the default.

Done when every candidate has evidence and a decision from the user.
