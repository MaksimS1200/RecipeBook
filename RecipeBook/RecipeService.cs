using System;
using System.Collections.Generic;
using System.Text;
using Microsoft.EntityFrameworkCore;
using RecipeBook;

namespace RecipeBook
{

    public class RecipeService
    {
        private readonly RecipeBookContext _db;

        public RecipeService(RecipeBookContext db)
        {
            _db = db;
        }

        public async Task<List<Recipe>> GetAllRecipes()
        {
            return await _db.Recipes
                .Include(r => r.Category)
                .Include(r => r.Ingredients)
                .Include(r => r.Steps)
                .OrderByDescending(r => r.CreatedAt)
                .ToListAsync();
        }

        public async Task<Recipe?> GetRecipe(int id)
        {
            return await _db.Recipes
                .Include(r => r.Category)
                .Include(r => r.Ingredients)
                .Include(r => r.Steps)
                .FirstOrDefaultAsync(r => r.Id == id);
        }

        public async Task AddRecipe(Recipe recipe, List<int> ingredientIds, List<RecipeStep> steps)
        {
            recipe.Ingredients = await _db.Ingredients.Where(i => ingredientIds.Contains(i.Id)).ToListAsync();
            recipe.Steps = steps;
            _db.Recipes.Add(recipe);
            await _db.SaveChangesAsync();
        }

        public async Task UpdateRecipe(Recipe recipe, List<int> ingredientIds, List<RecipeStep> steps)
        {
            var old = await _db.Recipes.Include(r => r.Ingredients).Include(r => r.Steps).FirstOrDefaultAsync(r => r.Id == recipe.Id);
            if (old == null) return;

            old.Title = recipe.Title;
            old.Description = recipe.Description;
            old.CategoryId = recipe.CategoryId;
            old.CookTimeMinutes = recipe.CookTimeMinutes;
            old.Difficulty = recipe.Difficulty;

            old.Ingredients.Clear();
            old.Ingredients = await _db.Ingredients.Where(i => ingredientIds.Contains(i.Id)).ToListAsync();

            _db.Steps.RemoveRange(old.Steps);
            old.Steps = steps;

            await _db.SaveChangesAsync();
        }

        public async Task DeleteRecipe(int id)
        {
            var recipe = await _db.Recipes.FindAsync(id);
            if (recipe != null)
            {
                _db.Recipes.Remove(recipe);
                await _db.SaveChangesAsync();
            }
        }

        public async Task<List<Category>> GetAllCategories() => await _db.Categories.ToListAsync();

        public async Task<List<Ingredient>> GetAllIngredients() => await _db.Ingredients.ToListAsync();

        public async Task<List<Recipe>> SearchRecipes(string? search, int? categoryId, int? maxTime)
        {
            var query = _db.Recipes.Include(r => r.Category).Include(r => r.Ingredients).Include(r => r.Steps).AsQueryable();

            if (!string.IsNullOrWhiteSpace(search))
                query = query.Where(r => r.Title.Contains(search) || r.Ingredients.Any(i => i.Name.Contains(search)));
            if (categoryId.HasValue)
                query = query.Where(r => r.CategoryId == categoryId);
            if (maxTime.HasValue)
                query = query.Where(r => r.CookTimeMinutes <= maxTime);

            return await query.OrderByDescending(r => r.CreatedAt).ToListAsync();
        }
    }
}
