page 50225 "CEco-Participation Trans Card"
{
    PageType = Card;
    SourceTable = "Clause Eco-Participation Trans";
    Caption = 'Eco-Participation Clause Translation', Comment = 'FRA="Traduction de la clause Eco-participation"';
    UsageCategory = Administration; // Ajouté pour que la page soit accessible dans la recherche
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            group(General)
            {
                field("Code"; Rec.Code) { ApplicationArea = All; }
                field("Type Document"; Rec."Type Document") { ApplicationArea = All; }
                field("Language Code"; Rec."Language Code") { ApplicationArea = All; }
                field("Description"; Rec.Description) { ApplicationArea = All; }
            }
        }
    }
}
