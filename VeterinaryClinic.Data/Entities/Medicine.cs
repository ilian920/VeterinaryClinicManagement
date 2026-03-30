using System;

namespace VeterinaryClinic.Data.Entities;

public class Medicine
{
    public int Id { get; set; }
    public string Name { get; set; } = string.Empty;
    public string Dosage { get; set; } = string.Empty;
    public int Quantity { get; set; }
    public DateTime ExpiryDate { get; set; }
    public decimal Cost { get; set; }
    public DateTime LastRestockDate { get; set; }
}
