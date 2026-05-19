using System;
using System.Collections.Generic;

namespace AkohoAspx.Models
{
    public class Recap
    {
        public List<LotOeufRecap> LotOeufsActive { get; set; } = new List<LotOeufRecap>();
        public List<LotRecap> Lots { get; set; } = new List<LotRecap>();

        // Totalite
        public decimal TotalDepense { get; set; }
        public decimal TotalObtetion { get; set; }
        public decimal TotalBenefice { get; set; }
    }
}
