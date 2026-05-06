using System;
using System.Collections.Generic;
using System.Text;

namespace RecipeBook
{

    public enum Difficulty { Easy, Medium, Hard }

    public class Recipe
    {
        public int Id { get; set; }
        public string Title { get; set; } = "";
        public string Description { get; set; } = "";
        public int CategoryId { get; set; }
        public int CookTimeMinutes { get; set; }
        public Difficulty Difficulty { get; set; }
        public DateTime CreatedAt { get; set; } = DateTime.Now;

        public Category? Category { get; set; }
        public List<Ingredient> Ingredients { get; set; } = new();
        public List<RecipeStep> Steps { get; set; } = new();
    }
}
