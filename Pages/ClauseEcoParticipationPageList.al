page 50220 "CEco-Participation List"
{
    PageType = List;
    SourceTable = "Clause Eco-Participation";
    Caption = 'Eco-Participation Clauses', comment = 'FRA="Clauses éco-participation"';
    UsageCategory = Lists;
    ApplicationArea = All;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
                field("Type Eco Participation"; Rec."Type Eco Participation")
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
                field("Description Line Document"; Rec."Description Line Document")
                {
                    ApplicationArea = All;
                }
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
                RunObject = page "CEco-Participation Card";
            }
        }
    }
}
