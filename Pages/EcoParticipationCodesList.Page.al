page 50230 "Eco-Participation Codes List"
{
    PageType = List;
    SourceTable = "EcoParticipation Codes";
    Caption = 'Eco-Participation Codes', Comment = 'FRA="Codes eco-participation"';
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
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

    actions
    {
        area(Processing)
        {
            action(New)
            {
                ApplicationArea = All;
                Caption = 'New';
                RunObject = page "Eco-Participation Codes Card";
            }
        }
    }
}
