using System;
using System.ComponentModel.DataAnnotations;

public class Employee
{
    [Key]
    public int Id { get; set; }

    [Required]
    [StringLength(100)]
    public string Name { get; set; }

    [Required]
    [Range(0, double.MaxValue)]
    public decimal Salary { get; set; }

    [Required]
    public DateTime JoiningDate { get; set; }

    // Foreign key for Department
    public int DepartmentId { get; set; }

    // Navigation property for lazy loading
    public virtual Department Department { get; set; }
}
