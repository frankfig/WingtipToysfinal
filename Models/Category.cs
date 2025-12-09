using Microsoft.AspNet.Identity;
using System;
using System.Linq;
using System.Web;
using System.ComponentModel.DataAnnotations;
using System.Collections.Generic;

namespace WingtipToys.Models
{
	public class Category
	{
		[ScaffoldColumn(false)]
		public int CategoryID { get; set; }

		[Required, StringLength(100), Display(Name = "Name")]
		public string CategoryName { get; set; }

		[Display(Name = "Product Description")]
		public string Description { get; set; }

		public virtual ICollection<Product> Products { get; set; }
	}
}