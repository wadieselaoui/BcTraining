page 50223 "CEcoParticipation TypeDoc Card"
{
    PageType = Card;
    SourceTable = "Clause Eco-Participation TypeD";
    Caption = 'Eco-Participation Clause per Document Type', Comment = 'FRA="Clauses Eco-participation par type de document"';
    UsageCategory = Administration; // ✅ Rend la page visible dans la recherche
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Code"; Rec.Code) { ApplicationArea = All; }
                field("Type Document"; Rec."Type Document") { ApplicationArea = All; }
                field("Description"; Rec.Description) { ApplicationArea = All; }
                field("Type Eco Participation"; Rec."Type Eco Participation") { ApplicationArea = All; }
            }
        }
    }
}
