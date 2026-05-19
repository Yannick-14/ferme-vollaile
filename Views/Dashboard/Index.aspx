<%@ Page Language="C#" Inherits="AkohoAspx.ViewsCodeBehind.Dashboard.DashboardIndexPage" %>
<%@ Import Namespace="System.Linq" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Dashboard - Elevage Akoho</title>
    <link rel="stylesheet" href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" />
    <link rel="stylesheet" href="/Content/dashboard.css" />
</head>
<body>
    <% Html.RenderPartial("Navigation"); %>

    <div class="container py-4">
        <h1 class="mb-4 dashboard-title">Dashboard</h1>

        <% var lots = Model != null ? Model.Lots : Enumerable.Empty<AkohoAspx.Models.LotRecap>(); %>
        <section>
            <% if (TempData["LotError"] != null) { %>
                <div class="alert alert-danger rounded-4 border-0 shadow-sm mb-4" role="alert">
                    <strong>Erreur :</strong> <%: TempData["LotError"] %>
                </div>
            <% } %>
            <% if (TempData["LotSuccess"] != null) { %>
                <div class="alert alert-success rounded-4 border-0 shadow-sm mb-4" role="alert">
                    <strong>Succès :</strong> <%: TempData["LotSuccess"] %>
                </div>
            <% } %>
        </section>

        <section class="mb-4">
            <div class="col-12 col-md-5 col-lg-4 panel-soft p-3">
                <form action="/Dashboard/ActualiserDate" method="post" class="d-flex align-items-end gap-2">
                    <div class="flex-grow-1">
                        <label for="DateActualiser" class="form-label">Personnaliser une date</label>
                        <input id="DateActualiser" name="DateActualiser" type="date" class="form-control" value="<%: AkohoAspx.Utils.Time.GetDateActuelle().ToString("yyyy-MM-dd") %>" />
                    </div>
                    <button type="submit" class="btn btn-primary">Actualiser</button>
                </form>
            </div>
        </section>

        <section class="mb-5">
            <h2 class="h5 mb-3 text-muted">Etat de financement global</h2>
            <div class="row g-3">
                <div class="col-12 col-md-4">
                    <div class="kpi-pill border shadow-sm bg-info bg-opacity-10">
                        <span class="kpi-label text-dark">Dépenses Totales</span>
                        <span class="kpi-value text-danger fs-5"><%: (Model != null ? Model.TotalDepense : 0).ToString("N2") %> Ar</span>
                    </div>
                </div>
                <div class="col-12 col-md-4">
                    <div class="kpi-pill border shadow-sm bg-info bg-opacity-10">
                        <span class="kpi-label text-dark">Revenus Estimés</span>
                        <span class="kpi-value text-success fs-5"><%: (Model != null ? Model.TotalObtetion : 0).ToString("N2") %> Ar</span>
                    </div>
                </div>
                <div class="col-12 col-md-4">
                    <div class="kpi-pill border shadow-sm bg-info bg-opacity-10">
                        <span class="kpi-label text-dark">Benefice Estimés</span>
                        <span class="kpi-value text-success fs-5"><%: (Model != null ? Model.TotalBenefice : 0).ToString("N2") %> Ar</span>
                    </div>
                </div>
            </div>

            <div class="text-start mt-3">
                <span class="badge bg-info text-dark px-3 py-2 rounded-pill fw-bold">
                    <%: Model != null ? Model.Lots.Count() : 0 %> Lots Akoho
                </span>

                <span class="badge bg-success text-dark px-3 py-2 rounded-pill fw-bold">
                    <%: Model != null ? Model.LotOeufsActive.Count() : 0 %> Lots Atody
                </span>
            </div>
        </section>

        <section>
            <h2 class="h4 mb-3">Tous les lots</h2>
            <% if (lots.Any()) { %>
                <div class="row g-4">
                    <% foreach (var lot in lots) { %>
                        <div class="col-12 col-md-6 col-xl-4 d-flex">
                            <div class="lot-card d-flex flex-column w-100">
                                <div class="lot-card-click p-3 p-lg-4">
                                    <div class="d-flex justify-content-between align-items-start gap-2 mb-3">
                                        <h3 class="lot-card-title mb-0"><%: lot.NomLot %></h3>
                                        <div class="d-flex flex-column align-items-end gap-1">
                                            <div class="d-flex align-items-center gap-1">
                                                <button class="btn btn-link p-0 text-primary opacity-50 hover-opacity-100 transition-all border-0 shadow-none d-flex align-items-center justify-content-center" 
                                                        data-bs-toggle="modal" 
                                                        data-bs-target="#lotModal_<%: lot.Id %>" 
                                                        title="Plus d'informations">
                                                    <svg xmlns="http://www.w3.org/2000/svg" width="18" height="18" fill="currentColor" class="bi bi-info-circle" viewBox="0 0 16 16">
                                                      <path d="M8 15A7 7 0 1 1 8 1a7 7 0 0 1 0 14m0 1A8 8 0 1 0 8 0a8 8 0 0 0 0 16"/>
                                                      <path d="m8.93 6.588-2.29.287-.082.38.45.083c.294.07.352.176.288.469l-.738 3.468c-.194.897.105 1.319.808 1.319.545 0 1.178-.252 1.465-.598l.088-.416c-.2.176-.492.246-.686.246-.275 0-.375-.193-.304-.533zM9 4.5a1 1 0 1 1-2 0 1 1 0 0 1 2 0"/>
                                                    </svg>
                                                </button>
                                                <span class="badge text-bg-light border shadow-sm">Lot #<%: lot.Id %></span>
                                            </div>
                                            <!-- <% if (lot.IsReadyToSell) { %>
                                                <span class="badge rounded-pill shadow-sm" style="background: linear-gradient(135deg, #10b981 0%, #059669 100%); color: white; font-size: 0.75rem; border: 1px solid rgba(255,255,255,0.2);">
                                                    ✅ Prêt à vendre
                                                </span>
                                            <% } %> -->
                                        </div>
                                    </div>

                                    <div class="kpi-grid">
                                        <div class="kpi-pill">
                                            <span class="kpi-label">Croissance</span>
                                            <span class="kpi-value text-primary"><%: lot.AgeDetail %></span>
                                        </div>
                                        <div class="kpi-pill">
                                            <span class="kpi-label">Prix d'achat</span>
                                            <span class="kpi-value"><%: lot.PrixAchat.ToString("N2") %> Ar</span>
                                        </div>
                                        <div class="kpi-pill">
                                            <span class="kpi-label">Dépense Sakafo</span>
                                            <span class="kpi-value text-danger"><%: lot.DepenseNourriture.ToString("N2") %> Ar</span>
                                        </div>
                                        <div class="kpi-pill">
                                            <span class="kpi-label">Nombre de pertes</span>
                                            <span class="kpi-value"><%: lot.NombreMort %></span>
                                        </div>
                                        <div class="kpi-pill">
                                            <span class="kpi-label">Nombre actuel</span>
                                            <span class="kpi-value"><%: lot.NombreActuel %></span>
                                        </div>
                                        <div class="kpi-pill">
                                            <span class="kpi-label">Poids unitaire</span>
                                            <span class="kpi-value fw-bold"><%: lot.PoidsActuelUnitaire.ToString("N2") %> g</span>
                                        </div>
                                        <div class="kpi-pill" style="grid-column: span 2;">
                                            <span class="kpi-label">Prix du lot actuel si vente</span>
                                            <span class="kpi-value text-success"><%: lot.PrixVenteLot.ToString("N2") %> Ar</span>
                                        </div>

                                        <div class="kpi-pill">
                                            <span class="kpi-label">Total Depense</span>
                                            <span class="kpi-value text-info"><%: lot.TotalDepense.ToString("N2") %> Ar</span>
                                        </div>
                                        <div class="kpi-pill">
                                            <span class="kpi-label">Total Revenu</span>
                                            <span class="kpi-value text-info"><%: lot.TotalRevenu.ToString("N2") %> Ar</span>
                                        </div>
                                    </div>
                                </div>
                                <%
                                    if (lot.ResteLotPondu == 0)
                                    {
                                        %>
                                        <div class="px-3 mb-lg-4 pb-3 pb-lg-4">
                                            <span class="badge rounded-pill shadow-sm" style="background: linear-gradient(135deg, #10b981 0%, #059669 100%); color: white; font-size: 0.75rem; border: 1px solid rgba(255,255,255,0.2);">
                                                ✅ Capacite d pondetion max atteint.
                                            </span>
                                        </div>
                                        <%
                                    } else
                                    {
                                %>
                                <div class="lot-actions px-3 px-lg-4 pb-3 pb-lg-4 d-grid gap-2">
                                    <a href="/Dashboard/MakaAtody?lotId=<%: lot.Id %>&raceId=<%: lot.RaceId %>" class="btn btn-action-blue">Récolter les Oeufs &rarr;</a>
                                    <a href="/Dashboard/SignalerMaty?lotId=<%: lot.Id %>" class="btn btn-action-red">Signaler une perte &rarr;</a>
                                </div>
                                    <%
                                    } %>
                            </div>
                        </div>

                        <div class="modal fade" id="lotModal_<%: lot.Id %>" tabindex="-1" aria-labelledby="lotModalLabel_<%: lot.Id %>" aria-hidden="true">
                            <div class="modal-dialog modal-lg modal-dialog-centered">
                                <div class="modal-content border-0 shadow">
                                    <div class="modal-header">
                                        <h5 class="modal-title" id="lotModalLabel_<%: lot.Id %>"><%: lot.NomLot %> - details</h5>
                                        <button type="button" class="btn-close" data-bs-dismiss="modal" aria-label="Close"></button>
                                    </div>
                                    <div class="modal-body">
                                        <div class="row g-2">
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>ID</span><strong><%: lot.Id %></strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>Max capacite lot</span><strong><%: lot.lot.MaxCapacitePondetion %></strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>Reste a pondre</span><strong><%: lot.ResteLotPondu %></strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>Race</span><strong><%: lot.Race != null ? lot.Race.Nom : lot.RaceId.ToString() %></strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>Pondu Unit Race</span><strong><%: lot.Race.CapacitePondetion %></strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>Nombre initial</span><strong><%: lot.NombreInitial %></strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>Poids initial</span><strong><%: lot.PoidsInitiale %> g</strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>Age du lot</span><strong><%: lot.AgeDetail %></strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>Poids actuel (Unit.)</span><strong><%: lot.PoidsActuelUnitaire > 0 ? lot.PoidsActuelUnitaire + " g" : "N/A" %></strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>Prix vente race </span><strong><%: lot.PrixVenteRaceUnitaire > 0 ? lot.PrixVenteRaceUnitaire.ToString("N2") + " Ar" : "N/A" %></strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi">
                                                    <span>Prix unit. estimé</span>
                                                    <strong class="text-success"><%: lot.PrixUnitEstime.ToString("N2") %> Ar</strong>
                                                </div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>Création</span><strong><%: lot.Creation.ToString("yyyy-MM-dd HH:mm") %></strong></div>
                                            </div>
                                            <div class="col-12 col-md-4">
                                                <div class="modal-kpi">
                                                    <span>Benefice actuel</span>
                                                    <strong class="<%: lot.Benefice >= 0 ? "text-success" : "text-danger" %>"><%: lot.Benefice.ToString("N2") %> Ar</strong>
                                                </div>
                                            </div>
                                        </div>

                                        <% if (lot.LotOeufSource != null) { %>
                                        <hr class="my-4 text-muted opacity-25">
                                        <h6 class="text-primary mb-3"><i class="bi bi-egg-fried me-2"></i>Détails du Lot d'Oeufs source</h6>
                                        <div class="row g-2">
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>ID Oeuf</span><strong>#<%: lot.LotOeufSource.Id %></strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>Oeufs récoltés</span><strong><%: lot.LotOeufSource.NbOeufs %></strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>Taux d'éclosion</span><strong><%: lot.LotOeufSource.Pourcentage.HasValue ? lot.LotOeufSource.Pourcentage.Value.ToString("0.##") + " %" : "100 %" %></strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>% Femelle</span><strong class="text-danger"><%: lot.ParametreSource != null ? lot.ParametreSource.PourcentageFemelle.ToString("0.##") + " %" : "N/A" %></strong></div>
                                            </div>
                                            <div class="col-6 col-md-4">
                                                <div class="modal-kpi"><span>% Mâle</span><strong class="text-primary"><%: lot.ParametreSource != null ? lot.ParametreSource.PourcentageMal.ToString("0.##") + " %" : "N/A" %></strong></div>
                                            </div>
                                        </div>
                                        <% } %>
                                    </div>
                                    <div class="modal-footer">
                                        <a href="/Dashboard/MakaAtody?lotId=<%: lot.Id %>&raceId=<%: lot.RaceId %>" class="btn btn-action-blue">Récolter les Oeufs</a>
                                        <a href="/Dashboard/SignalerMaty?lotId=<%: lot.Id %>" class="btn btn-action-red">Signaler une perte</a>
                                    </div>
                                </div>
                            </div>
                        </div>
                    <% } %>
                </div>
            <% } else { %>
                <div class="alert alert-info">Aucun lot disponible.</div>
            <% } %>
        </section>
        <div class="row g-4 mt-3">
            <h2 class="h2 fw-bold mb-0">Lots atody</h2>
            <% if (Model != null && Model.LotOeufsActive.Any()) { %>
                <% foreach (var lotOeuf in Model.LotOeufsActive) { 
                        bool estPret = lotOeuf.DateEclosion.HasValue && AkohoAspx.Utils.Time.GetDateActuelle() >= lotOeuf.DateEclosion.Value;
                        bool eclos = lotOeuf.DateEclosion.Value > AkohoAspx.Utils.Time.GetDateActuelle();
                %>
                    <div class="col-12 col-md-6 col-lg-4">
                        <div class="egg-card h-100">
                            <div class="egg-card-header">
                                <h3 class="h6 mb-0 fw-bold text-amber-900">Lot atody</h3>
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
                                        <!-- <span class="info-value fw-bold"><%: lotOeuf.PrixVenteUnitaire.ToString("N2") %> Ar</span> -->
                                        <span class="info-value fw-bold"><%: eclos ? lotOeuf.PrixVenteUnitaire.ToString("N2") : "0" %> Ar</span>
                                    </div>
                                    <div class="info-item" style="border-bottom: none;">
                                        <span class="info-label">Valeur Totale</span>
                                        <!-- <span class="info-value text-success fw-bold text-end"><%: lotOeuf.PrixVenteTotal.ToString("N2") %> Ar</span> -->
                                        <!-- <span class="fw-bold text-end"><%: eclos %></span> -->
                                        <span class="info-value text-success fw-bold text-end"><%: eclos ? lotOeuf.PrixVenteTotal.ToString("N2") : "0" %> Ar</span>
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
                        <!-- <a href="/Dashboard/Index" class="btn btn-outline-primary mt-3">Retour au Dashboard</a> -->
                    </div>
                </div>
            <% } %>
        </div>
    </div>

    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
    <script>
        document.querySelectorAll('.lot-actions a').forEach(function (link) {
            link.addEventListener('click', function (event) {
                event.stopPropagation();
            });
        });
    </script>
</body>
</html>
