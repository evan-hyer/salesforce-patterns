export function* openTasks(tasks) {
  for (const task of tasks) if (task.Status !== "Completed") yield task;
}
