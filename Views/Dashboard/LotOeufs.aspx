<%@ Page Language="C#" Inherits="AkohoAspx.ViewsCodeBehind.Dashboard.LotOeufsPage" %>
<%@ Import Namespace="System.Linq" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Lots d'Oeufs - Elevage Akoho</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" />
    <link rel="stylesheet" href="/Content/dashboard.css" />
</head>
<body>
    <% Html.RenderPartial("Navigation"); %>

    <div class="container py-5">
        <div class="page-header d-flex justify-content-between align-items-end">
            <div>
                <!-- <section class="mb-4">
                    <div class="col-12 col-md-5 col-lg-4 panel-soft p-3">
                        <form action="/Dashboard/ActualiserDate" method="post" class="d-flex align-items-end gap-2">
                            <div class="flex-grow-1">
                                <label for="DateActualiser" class="form-label">Personnaliser une date</label>
                                <input id="DateActualiser" name="DateActualiser" type="date" class="form-control" value="<%: AkohoAspx.Utils.Time.GetDateActuelle().ToString("yyyy-MM-dd") %>" />
                            </div>
                            <button type="submit" class="btn btn-primary">Actualiser</button>
                        </form>
                    </div>
                </section> -->
                <!-- <nav aria-label="breadcrumb">
                    <ol class="breadcrumb mb-2">
                        <li class="breadcrumb-item"><a href="/Dashboard/Index" class="text-decoration-none text-muted">Dashboard</a></li>
                        <li class="breadcrumb-item active" aria-current="page">Lots d'Oeufs</li>
                    </ol>
                </nav> -->
                <h1 class="h2 fw-bold mb-0">Lots d'Oeufs</h1>
                <!-- <p class="text-muted mb-0">Visualisez et faites éclore vos récoltes d'Oeufs actives.</p> -->
            </div>
            <div class="text-end">
                <span class="badge bg-warning text-dark px-3 py-2 rounded-pill fw-bold">
                    <%: Model != null ? Model.LotOeufsActive.Count() : 0 %> Lots Actifs
                </span>
            </div>
        </div>

        <div class="row g-4">
            <% if (Model != null && Model.LotOeufsActive.Any()) { %>
                <% foreach (var lotOeuf in Model.LotOeufsActive) { 
                        bool estPret = lotOeuf.DateEclosion.HasValue && AkohoAspx.Utils.Time.GetDateActuelle() >= lotOeuf.DateEclosion.Value;
                %>
                    <div class="col-12 col-md-6 col-lg-4">
                        <div class="egg-card h-100">
                            <div class="egg-card-header">
                                <h3 class="h6 mb-0 fw-bold text-amber-900">Lot d'Oeufs</h3>
                                <span class="egg-id-badge">#<%: lotOeuf.Id %></span>
                            </div>
                            <div class="egg-card-body">
                                <div class="egg-quantity-box">
                                    <span class="egg-quantity-value"><%: lotOeuf.NbOeufs %></span>
                                    <span class="egg-quantity-label">Oeufs récoltés</span>
                                </div>
                                
                                <div class="info-grid">
                                    <div class="info-item">
                                        <span class="info-label">Race</span>
                                        <span class="info-value text-primary"><%: lotOeuf.Race != null ? lotOeuf.Race.Nom : "Inconnue" %></span>
                                    </div>
                                    <div class="info-item">
                                        <span class="info-label">Récolté le</span>
                                        <span class="info-value"><%: lotOeuf.Creation.ToString("dd MMM yyyy") %></span>
                                    </div>
                                    <div class="info-item">
                                        <span class="info-label">Éclosion prévue</span>
                                        <span class="info-value"><%: lotOeuf.DateEclosion.HasValue ? lotOeuf.DateEclosion.Value.ToString("dd MMM yyyy") : "-" %></span>
                                    </div>
                                    <div class="info-item">
                                        <span class="info-label">Prix Unit. (E)</span>
                                        <span class="info-value fw-bold"><%: lotOeuf.PrixVenteUnitaire.ToString("N2") %> Ar</span>
                                    </div>
                                    <div class="info-item" style="border-bottom: none;">
                                        <span class="info-label">Valeur Totale</span>
                                        <span class="info-value text-success fw-bold text-end"><%: lotOeuf.PrixVenteTotal.ToString("N2") %> Ar</span>
                                    </div>
                                </div>
                                <% if (estPret) { %>
                                <a href="/Dashboard/EclosOeuf?lotOeufId=<%: lotOeuf.Id %>" 
                                   class="btn-eclore-premium text-decoration-none d-flex align-items-center justify-content-center gap-2 <%= estPret ? "pulse-premium" : "" %>">
                                    Eclore
                                </a>
                                <% } %>
                            </div>
                        </div>
                    </div>
                <% } %>
            <% } else { %>
                <div class="col-12">
                    <div class="text-center py-5 bg-white rounded-4 border">
                        <h2 class="h4 text-muted">Aucun lot d'Oeufs actif</h2>
                        <a href="/Dashboard/Index" class="btn btn-outline-primary mt-3">Retour au Dashboard</a>
                    </div>
                </div>
            <% } %>
        </div>
    </div>
</body>
</html>
