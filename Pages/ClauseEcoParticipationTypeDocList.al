page 50222 "CEcoParticipation TypeDoc List"
{
    PageType = List;
    SourceTable = "Clause Eco-Participation TypeD";
    Caption = 'Eco-Participation Clauses per Document Type', comment = 'FRA="Clauses Eco-participation par type de document"';
    UsageCategory = Lists; // Obligatoire pour apparaître dans la recherche
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Code"; Rec.Code) { ApplicationArea = All; }
                field("Type Document"; Rec."Type Document") { ApplicationArea = All; }
                field("Description"; Rec.Description) { ApplicationArea = All; }
                field("Type Eco Participation"; Rec."Type Eco Participation") { ApplicationArea = All; }
            }
        }
    }

    actions
    {
        area(processing)
        {
            action(New)
            {
                ApplicationArea = All;
                Caption = 'New';
                RunObject = page "CEcoParticipation TypeDoc Card";
            }
        }
    }
}
