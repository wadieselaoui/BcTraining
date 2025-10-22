pageextension 50212 SalesOrderExt extends "Sales Order"
{
    layout
    {
        addlast(General)
        {
            field("Total Eco-Participation"; Rec."Total Eco-Participation")
            {
                ApplicationArea = All;
                Caption = 'Total éco-participation';
                Editable = false;
                // ToolTip = '';


            }
        }
    }
}
