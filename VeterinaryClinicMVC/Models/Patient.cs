namespace VeterinaryClinicMVC.Models
{
    public class Patient
    {
        public int Id { get; set; }
        public string? Name { get; set; }
        public int Age { get; set; }
        public string? Species { get; set; }
        public string? Breed { get; set; }
        public string? Owner { get; set; }
    }
}
