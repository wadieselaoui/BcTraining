page 50221 "CEco-Participation Card"
{
    PageType = Card;
    SourceTable = "Clause Eco-Participation";
    Caption = 'Eco-Participation Clause', Comment = 'FRA="Fiche Clause Eco-participation"';
    UsageCategory = Administration; // ✅ Rend la page visible dans la recherche
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Type Eco Participation"; Rec."Type Eco Participation")
                {
                    ApplicationArea = All;
                }
                field("Code"; Rec."Code")
                {
                    ApplicationArea = All;
                }
                field("Description"; Rec."Description")
                {
                    ApplicationArea = All;
                }
                field("Description Line Document"; Rec."Description Line Document")
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
