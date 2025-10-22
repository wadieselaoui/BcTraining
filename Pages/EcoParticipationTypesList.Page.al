page 50240 "Eco-Participation Types List"
{
    PageType = List;
    SourceTable = "EcoParticipation Types";
    Caption = 'Eco-Participation Types', comment = 'FRA="Liste des types éco-participation"';
    ApplicationArea = All;
    UsageCategory = Lists;

    layout
    {
        area(content)
        {
            repeater(Group)
            {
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

    actions
    {
        area(Processing)
        {
            action(New)
            {
                Caption = 'New';
                ApplicationArea = All;
                RunObject = page "Eco-Participation Types Card";
            }
        }
    }
}
