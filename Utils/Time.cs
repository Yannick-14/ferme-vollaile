using System;
using System.Web;

namespace AkohoAspx.Utils
{
    public class Time
    {
        private static HttpContext Current => HttpContext.Current;
        // Getter qui lit depuis la Session ou retourne DateTime.Now
        public static DateTime GetDateActuelle()
        {
            if (Current != null && Current.Session != null && Current.Session["DateActuelle"] != null)
            {
                if (Current.Session["DateActuelle"] is DateTime dateActuelle)
                {
                    return dateActuelle;
                }
            }
            return DateTime.Now;
        }

        public static void SetDateActuelle(DateTime date)
        {
            if (Current != null && Current.Session != null)
            {
                Current.Session["DateActuelle"] = date;
            }
        }

        public static void ResetDateActuelle()
        {
            if (Current != null && Current.Session != null) { Current.Session.Remove("DateActuelle"); }
        }

        public static DateTime creationDateAvecJour(int jours)
        {
            return DateTime.Now.AddDays(jours);
        }

        public static int getSemaineEcouler(DateTime date, DateTime dateActuelle)
        {
            int totalDays = (int)(dateActuelle.Date - date.Date).TotalDays;
            if (totalDays < 0) return 1;

            // J1 à J7 = Semaine 1 (Diff 0 à 6)
            // J8 = Semaine 2 (Diff 7)
            return (totalDays / 7) + 1;
        }

        public static int getJoursEcouleesDerniereSemaine(DateTime dateCreation, DateTime dateActuelle)
        {
            int totalDays = (int)(dateActuelle.Date - dateCreation.Date).TotalDays;
            if (totalDays < 0) return 1;

            // Retourne le jour dans la semaine courante (1 à 7)
            return (totalDays % 7) + 1;
        }

        public static string getAgeDetail(DateTime dateCreation, DateTime dateActuelle)
        {
            int totalDays = (int)(dateActuelle.Date - dateCreation.Date).TotalDays;
            if (totalDays < 0) return "0 jour";

            int weeks = totalDays / 7;
            int days = (totalDays % 7) + 1;

            if (weeks == 0) return $"{days} jour{(days > 1 ? "s" : "")}";
            
            return $"{weeks} semaine{(weeks > 1 ? "s" : "")} + {days} jour{(days > 1 ? "s" : "")}";
        }
    }
}
