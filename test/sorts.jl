using TheAlgorithms.Sorts

@testset "Sorts" begin
    @testset "bogo_sort" begin
        x = [3, 1, 4, 2]
        bogo_sort!(x)
        @test x == [1, 2, 3, 4]
    end

    @testset "deterministic sorts" begin
        sorts = [
            bubble_sort!
            bucket_sort!
            counting_sort!
            exchange_sort!
            heap_sort!
            insertion_sort!
            merge_sort!
            quick_sort!
            selection_sort!
        ]

        for f in sorts
            x = [3, 5, 1, 4, 2]
            f(x)
            @test x == [1, 2, 3, 4, 5]

            y = [5, 2, 2, 2, 1, 5, 2, 34, 6, 4, 3, 2, 1, 2, 3, 4, 10, 1]
            f(y)
            @test y == [1, 1, 1, 2, 2, 2, 2, 2, 2, 3, 3, 4, 4, 5, 5, 6, 10, 34]

            z = []
            f(z)
            @test z == []

            s = [1]
            f(s)
            @test s == [1]
        end

        cs = [9, 3, 1, 2, 8]
        counting_sort!(cs, 2, 4)
        @test cs == [9, 1, 2, 3, 8]
        i8 = Int8[100, -100, 0]
        counting_sort!(i8)
        @test i8 == Int8[-100, 0, 100]
        bs = [true, false, true]
        counting_sort!(bs)
        @test bs == [false, true, true]
        hs = [3.0, 1.0, 2.0]
        heap_sort!(hs)
        @test hs == [1.0, 2.0, 3.0]
        @test isnothing(heap_sort!(hs, >, 0))
        @test isempty(bucket_sort!(Int[], 5))
    end
end
