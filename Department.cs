using System.ComponentModel.DataAnnotations;

public class Department
{
    [Key]
    public int Id { get; set; }

    [Required]
    [StringLength(100)]
    public string Name { get; set; }

    // Navigation property for lazy loading
    public virtual ICollection<Employee> Employees { get; set; }
}
