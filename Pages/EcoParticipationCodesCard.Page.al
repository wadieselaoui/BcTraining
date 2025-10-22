page 50231 "Eco-Participation Codes Card"
{
    PageType = Card;
    SourceTable = "EcoParticipation Codes";
    Caption = 'Eco-Participation Code', Comment = 'FRA="Fiche code éco-participation"';
    ApplicationArea = All;
    UsageCategory = Tasks;

    layout
    {
        area(content)
        {
            group(General)
            {
                field(Code; Rec.Code) { ApplicationArea = All; }
                field(Description; Rec.Description) { ApplicationArea = All; }
                field(Type; Rec.Type) { ApplicationArea = All; }
                field(Family; Rec.Family) { ApplicationArea = All; }
                field("Eco-Organization"; Rec."Eco-Organization") { ApplicationArea = All; }
                field("Product Posting Group Code"; Rec."Product Posting Group Code") { ApplicationArea = All; }
                field(TEST; Rec.TEST) { ApplicationArea = All; }
            }
        }
    }
}
