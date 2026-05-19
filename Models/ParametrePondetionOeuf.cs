using System;
using System.Collections.Generic;

namespace AkohoAspx.Models
{
    public class ParametrePondetionOeuf
    {
        public int Id { get; set; }
        public int LotOeufId { get; set; }
        public decimal PourcentageMal { get; set; }
        public decimal PourcentageFemelle { get; set; }

        public virtual LotOeuf LotOeuf { get; set; }
    }
}
