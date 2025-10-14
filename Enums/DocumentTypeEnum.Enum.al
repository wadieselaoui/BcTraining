enum 50100 "Document Type Enum"
{
    Extensible = true;
    Caption = 'Type de document';

    value(0; "Purchase Order")
    {
        Caption = 'Commande d''achat';
    }
    value(1; "Quote")
    {
        Caption = 'Devis';
    }
    value(2; "Sales Order")
    {
        Caption = 'Commande de vente';
    }
    value(3; "Sales Invoice")
    {
        Caption = 'Facture de vente';
    }
    value(4; "Credit Memo")
    {
        Caption = 'Avoir';
    }
}
