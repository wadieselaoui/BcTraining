page 50224 "CEco-Participation Trans List"
{
    PageType = List;
    SourceTable = "Clause Eco-Participation Trans";
    Caption = 'Eco-Participation Clause Translations', comment = 'FRA="Traduction de la clause Eco-participation"';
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
                field("Language Code"; Rec."Language Code") { ApplicationArea = All; }
                field("Description"; Rec.Description) { ApplicationArea = All; }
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
                RunObject = page "CEco-Participation Trans Card";
            }
        }
    }
}
