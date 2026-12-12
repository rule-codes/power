#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Power
    import Testing

    extension Allocations {
        @Test
        func `Power.watts(_:)`() {
            Self.record("Power.watts(_:)", expected: 0) { Benchmark.consume(Power.watts(2.5)) }
        }

        @Test
        func `Tagged.*(_:_:)`() {
            Self.record("Tagged::Tagged.*(_:_:)", expected: 0) {
                Benchmark.consume(Power.watts(3.0) * Time.Duration.seconds(2.0))
            }
        }

        @Test
        func `Tagged./(_:_:)`() {
            Self.record("Tagged::Tagged./(_:_:)", expected: 0) {
                Benchmark.consume(Energy.joules(6.0) / Time.Duration.seconds(2.0))
            }
        }
    }
#endif
