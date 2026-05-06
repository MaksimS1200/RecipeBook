using System;
using System.Collections.Generic;
using System.Text;
using Microsoft.EntityFrameworkCore;
using RecipeBook;

namespace RecipeBook
{


    public class RecipeBookContext : DbContext
    {
        public DbSet<Recipe> Recipes => Set<Recipe>();
        public DbSet<Category> Categories => Set<Category>();
        public DbSet<Ingredient> Ingredients => Set<Ingredient>();
        public DbSet<RecipeStep> Steps => Set<RecipeStep>();

        protected override void OnConfiguring(DbContextOptionsBuilder options)
        {
            options.UseSqlite(@"Data Source=(localdb)\MSSQLLocalDB;Initial Catalog=recept;Integrated Security=True;Encrypt=False;");
        }
    }
}
