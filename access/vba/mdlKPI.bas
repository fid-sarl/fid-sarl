Attribute VB_Name = "mdlKPI"
Option Compare Database
Option Explicit

Public Function KPI_ChiffreAffaires(ByVal DateDebut As Date, ByVal DateFin As Date) As Currency
    Dim sqlText As String
    sqlText = "SELECT Sum(Nz(Montant,0)) AS TotalCA FROM tblVentes " & _
              "WHERE DateVente Between #" & Format(DateDebut, "mm/dd/yyyy") & "# And #" & Format(DateFin, "mm/dd/yyyy") & "#;"
    KPI_ChiffreAffaires = Nz(CurrentDb.OpenRecordset(sqlText)("TotalCA"), 0)
End Function

Public Function KPI_ChargesTotales(ByVal DateDebut As Date, ByVal DateFin As Date) As Currency
    Dim sqlText As String
    sqlText = "SELECT Sum(Nz(Montant,0)) AS TotalCharges FROM tblCharges " & _
              "WHERE DateCharge Between #" & Format(DateDebut, "mm/dd/yyyy") & "# And #" & Format(DateFin, "mm/dd/yyyy") & "#;"
    KPI_ChargesTotales = Nz(CurrentDb.OpenRecordset(sqlText)("TotalCharges"), 0)
End Function

Public Function KPI_ResultatNet(ByVal DateDebut As Date, ByVal DateFin As Date) As Currency
    KPI_ResultatNet = KPI_ChiffreAffaires(DateDebut, DateFin) - KPI_ChargesTotales(DateDebut, DateFin)
End Function

Public Function KPI_TauxEmploiFeminin() As Double
    Dim nbFemmes As Double
    Dim nbTotal As Double

    nbFemmes = Nz(DCount("*", "tblPersonnel", "Actif=True AND Sexe='F'"), 0)
    nbTotal = Nz(DCount("*", "tblPersonnel", "Actif=True"), 0)

    If nbTotal = 0 Then
        KPI_TauxEmploiFeminin = 0
    Else
        KPI_TauxEmploiFeminin = nbFemmes / nbTotal
    End If
End Function
