using System;
using System.Collections.Generic;
using System.Text;

namespace RecipeBook
{
    public class RecipeStep
    {
        public int Id { get; set; }
        public int RecipeId { get; set; }
        public int StepNumber { get; set; }
        public string Text { get; set; } = "";
    }
}
