namespace ToDoItems
{
    public interface ITodoList
    {
        int Count { get; }
        void AddItem(string title, bool isUrgent);
        bool Remove(int number);
        bool ToggleDone(int number);
        ToDo GetAt(int index);

        int CountDone { get; }
        IReadOnlyList<ToDo> GetPending();
        IReadOnlyList<ToDo> GetUrgent();
        IReadOnlyList<string> GetTitles();
        IReadOnlyList<ToDo> GetSortedByTitle();
        bool RemoveByTitle(string title);
        IReadOnlyList<ToDo> GetAll();
    }
}
