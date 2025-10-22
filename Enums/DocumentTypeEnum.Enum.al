enum 50200 "Eco Participation Document Type"
{
    Extensible = true;
    Caption = 'Eco Participation Document Type', Comment = 'FRA="Type de document éco-participation"';

    value(0; "Purchase Order")
    {
        Caption = 'Purchase Order', Comment = 'FRA="Commande d''achat"';
    }
    value(1; "Purchase Quote")
    {
        Caption = 'Purchase Quote', Comment = 'FRA="Devis"';
    }
    value(2; "Sales Order")
    {
        Caption = 'Sales Order', Comment = 'FRA="Commande de vente"';
    }
    value(3; "Sales Invoice")
    {
        Caption = 'Sales Invoice', Comment = 'FRA="Facture de vente"';
    }
    value(4; "Sales Credit Memo")
    {
        Caption = 'Sales Credit Memo', Comment = 'FRA="Avoir"';
    }
}
