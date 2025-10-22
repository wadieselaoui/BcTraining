page 50206 "EcoParticipation Families Card"
{
    Caption = 'Eco-participation family', Comment = 'FRA="Fiche famille éco-participation"';
    PageType = Card;
    SourceTable = "EcoParticipation Families";
    ApplicationArea = All;
    UsageCategory = Tasks;
    Editable = true;

    layout
    {
        area(content)
        {
            group(General)
            {
                Caption = 'General', Comment = 'FRA="Général"';
                field("Eco Tax Type"; Rec."Eco Tax Type")
                {
                    ApplicationArea = All;
                }
                field(Code; Rec.Code)
                {
                    ApplicationArea = All;
                }
                field(Description; Rec.Description)
                {
                    ApplicationArea = All;
                }
            }
        }
    }
}
