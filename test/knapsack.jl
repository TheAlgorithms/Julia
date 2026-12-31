using TheAlgorithms.KnapSack
@testset "Knapsack" begin
    @testset "Knapsack: DpZeroOnePack!" begin
        dp = zeros(Int, 20)
        @test zero_one_pack!(20, [1, 3, 11], [2, 5, 30], dp) == 37
        dp = zeros(Int, 10)
        @test zero_one_pack!(10, [1, 3, 11], [20, 5, 80], dp) == 25
        @test zero_one_pack!(0, [1], [5], Int[]) == 0
    end

    @testset "Knapsack: DpCompletePack!" begin
        dp = zeros(Int, 20)
        @test complete_pack!(20, [1, 2, 9], [1, 3, 20], dp) == 43
        dp = zeros(Int, 10)
        @test complete_pack!(10, [1, 3, 11], [20, 5, 80], dp) == 200
        @test complete_pack!(0, [1], [5], Int[]) == 0
    end

    @testset "Knapsack: GaZeroOnePack!" begin
        w = [1, 3, 11]
        v = [2, 5, 30]
        @test zero_one_pack!(20, w, v) == 37
        @test w == [1, 3, 11] && v == [2, 5, 30]
        @test zero_one_pack!(10, [1, 3, 11], [20, 5, 80]) == 25
        @test zero_one_pack!(10, [1], [-5]) == 0
    end

    @testset "Knapsack: GaCompletePack!" begin
        w = [1, 2, 9]
        v = [1, 3, 20]
        @test complete_pack!(20, w, v) == 43
        @test w == [1, 2, 9] && v == [1, 3, 20]
        @test complete_pack!(10, [1, 3, 11], [20, 5, 80]) == 200
        @test_throws ArgumentError complete_pack!(10, [0], [5])
    end
end
