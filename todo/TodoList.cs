using UTI;

namespace ToDoItems
{
    public class TodoList : ITodoList
    {
        private readonly List<ToDo> items = new();

        public int Count => items.Count;
        public int CountDone => (items.Where(items=>items.IsDone)).Count();

        public void AddItem(string title, bool isUrgent)
        {
            if (isUrgent)
            {
                items.Add(new UrgentTodoItem(title));
            }
            else
            {
                items.Add(new ToDo(title));
            }
        }

        public bool Remove(int number)
        {
            if (number < 1 || number > items.Count)
            {
                return false;
            }

            items.RemoveAt(number - 1);
            return true;
        }

        public bool ToggleDone(int number)
        {
            if (number < 1 || number > items.Count)
            {
                return false;
            }

            items[number - 1].ToggleDone();
            return true;
        }

        public ToDo GetAt(int index)
        {
            return items[index];
        }

        public IReadOnlyList<ToDo> GetPending()
        {
            return items.Where(t => !t.IsDone).ToList();
        }

        public IReadOnlyList<ToDo> GetUrgent()
        {
            return items.Where(t => t is UrgentTodoItem).ToList();
        }

        public IReadOnlyList<string> GetTitles()
        {
            return items.Select(t=>t.Item).ToList();
        }

       public IReadOnlyList<ToDo> GetSortedByTitle()
        {
            return items.OrderBy(t=>t.Item).ToList();
        }
        public bool RemoveByTitle(string title)
        {
            var found = items.FirstOrDefault(t =>
                string.Equals(t.Item.Trim(), title.Trim(), StringComparison.OrdinalIgnoreCase));

            if (found == null)
            {
                return false;
            }

            items.Remove(found);
            return true;
        }
       public IReadOnlyList<ToDo> GetAll()
        {
            return items.Select(t => t ).ToList();
        }
    }
}
