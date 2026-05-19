using System;

namespace AkohoAspx.Models
{
    public class LotOeufRecap
    {
        public int Id { get; set; }
        public DateTime Creation { get; set; }
        public DateTime? DateEclosion { get; set; }
        public int LotParentId { get; set; }
        public int RaceId { get; set; }
        public int NbOeufs { get; set; }
        public decimal? Pourcentage { get; set; }
        public bool Validation { get; set; }
        public Race Race { get; set; }

        public decimal PrixVenteUnitaire { get; set; }
        public DateTime DateActuelle { get; set; }

        // On injecte la valeur seulement si la date d'éclosion est inférieure à la date actuelle
        // public decimal PrixVenteTotal => (DateEclosion.HasValue && DateEclosion.Value < DateActuelle) ? PrixVenteUnitaire * NbOeufs : 0;
        public decimal PrixVenteTotal => (DateEclosion.Value < DateActuelle) ? 0 : PrixVenteUnitaire * NbOeufs;

        public LotOeufRecap() {}

        public LotOeufRecap(LotOeuf lotOeuf, decimal prixVenteUnitaire = 500, DateTime? dateActuelle = null)
        {
            Id = lotOeuf.Id;
            Creation = lotOeuf.Creation;
            DateEclosion = lotOeuf.DateEclosion;
            LotParentId = lotOeuf.LotParentId;
            RaceId = lotOeuf.RaceId;
            NbOeufs = lotOeuf.NbOeufs;
            Pourcentage = lotOeuf.Pourcentage;
            Validation = lotOeuf.Validation;
            Race = lotOeuf.Race;

            PrixVenteUnitaire = prixVenteUnitaire;
            DateActuelle = dateActuelle ?? DateTime.Now;
        }
    }
}
