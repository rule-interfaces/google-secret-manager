#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Byte
    import Google_Secret_Manager
    import HTTP
    import HTTP_Router
    import Testing

    extension Allocations {
        @Test
        func `Path calls 1`() {
            let api = Google.SecretManager.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let path = Google.SecretManager.Path(api)
            Self.record("Google.SecretManager.Path.init(_:)", expected: 0) {
                Benchmark.consume(Google.SecretManager.Path(api))
            }
            Self.record("Google.SecretManager.Path.projects", expected: 0) {
                Benchmark.consume(path.projects)
            }
            Self.record("Google.SecretManager.Path.project(_:)", expected: 0) {
                Benchmark.consume(path.project("a"))
            }
            Self.record("Google.SecretManager.Path.Project.locations", expected: 0) {
                Benchmark.consume(path.project("p").locations)
            }
            Self.record("Google.SecretManager.Path.Project.Locations.list(extraLocationTypes:filter:pageSize:pageToken:)", expected: 7) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").locations.list())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.secrets", expected: 0) {
                Benchmark.consume(path.project("p").secrets)
            }
            Self.record("Google.SecretManager.Path.Project.Secrets.list(filter:pageSize:pageToken:)", expected: 7) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secrets.list())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Secrets.create(_:_:)", expected: 18) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secrets.create(.init(), .init()))
                } catch {}
            }
        }

        @Test
        func `Path calls 2`() {
            let api = Google.SecretManager.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let path = Google.SecretManager.Path(api)
            Self.record("Google.SecretManager.Path.Project.location(_:)", expected: 0) {
                Benchmark.consume(path.project("p").location("a"))
            }
            Self.record("Google.SecretManager.Path.Project.Location.get()", expected: 8) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").get())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.backups", expected: 0) {
                Benchmark.consume(path.project("p").location("l").backups)
            }
            Self.record("Google.SecretManager.Path.Project.Location.Backups.list(filter:orderBy:pageSize:pageToken:)", expected: 12) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").backups.list())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Backups.create(_:_:)", expected: 17) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").backups.create(.init(), .init()))
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.operations", expected: 0) {
                Benchmark.consume(path.project("p").location("l").operations)
            }
            Self.record("Google.SecretManager.Path.Project.Location.Operations.list(filter:pageSize:pageToken:returnPartialSuccess:)", expected: 10) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").operations.list())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.secrets", expected: 0) {
                Benchmark.consume(path.project("p").location("l").secrets)
            }
        }

        @Test
        func `Path calls 3`() {
            let api = Google.SecretManager.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let path = Google.SecretManager.Path(api)
            Self.record("Google.SecretManager.Path.Project.Location.Secrets.list(filter:pageSize:pageToken:)", expected: 10) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secrets.list())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secrets.create(_:_:)", expected: 21) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secrets.create(.init(), .init()))
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.backup(_:)", expected: 0) {
                Benchmark.consume(path.project("p").location("l").backup("a"))
            }
            Self.record("Google.SecretManager.Path.Project.Location.Backup.get()", expected: 13) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").backup("b").get())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Backup.update(_:_:)", expected: 18) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").backup("b").update(.init(), .init()))
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Backup.delete(etag:)", expected: 11) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").backup("b").delete())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Backup.restore(destinationSecretId:destinationSecretParent:kmsKeyName:)", expected: 19) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").backup("b").restore(destinationSecretId: "a", destinationSecretParent: "a"))
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.operation(_:)", expected: 0) {
                Benchmark.consume(path.project("p").location("l").operation("a"))
            }
        }

        @Test
        func `Path calls 4`() {
            let api = Google.SecretManager.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let path = Google.SecretManager.Path(api)
            Self.record("Google.SecretManager.Path.Project.Location.Operation.cancel()", expected: 11) {
                do throws(Google.SecretManager.Failure) {
                    try await path.project("p").location("l").operation("o").cancel()
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Operation.get()", expected: 11) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").operation("o").get())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.secret(_:)", expected: 0) {
                Benchmark.consume(path.project("p").location("l").secret("a"))
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.addVersion(payload:)", expected: 20) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").addVersion(payload: .init()))
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.get()", expected: 15) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").get())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.update(_:_:)", expected: 22) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").update(.init(), .init()))
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.delete(etag:)", expected: 11) {
                do throws(Google.SecretManager.Failure) {
                    try await path.project("p").location("l").secret("s").delete()
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.enableManagedRotation(cloudSqlSingleUserCredentials:)", expected: 20) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").enableManagedRotation())
                } catch {}
            }
        }

        @Test
        func `Path calls 5`() {
            let api = Google.SecretManager.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let path = Google.SecretManager.Path(api)
            Self.record("Google.SecretManager.Path.Project.Location.Secret.getIamPolicy(optionsRequestedPolicyVersion:)", expected: 11) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").getIamPolicy())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.rotateSecret(_:)", expected: 19) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").rotateSecret([:]))
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.setIamPolicy(policy:updateMask:)", expected: 19) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").setIamPolicy(policy: .init()))
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.testIamPermissions(permissions:)", expected: 17) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").testIamPermissions())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.versions", expected: 0) {
                Benchmark.consume(path.project("p").location("l").secret("s").versions)
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.Versions.list(filter:pageSize:pageToken:)", expected: 13) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").versions.list())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.version(_:)", expected: 0) {
                Benchmark.consume(path.project("p").location("l").secret("s").version("a"))
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.Version.access()", expected: 14) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").version("1").access())
                } catch {}
            }
        }

        @Test
        func `Path calls 6`() {
            let api = Google.SecretManager.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let path = Google.SecretManager.Path(api)
            Self.record("Google.SecretManager.Path.Project.Location.Secret.Version.destroy(etag:)", expected: 22) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").version("1").destroy())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.Version.disable(etag:)", expected: 22) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").version("1").disable())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.Version.enable(etag:)", expected: 22) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").version("1").enable())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Location.Secret.Version.get()", expected: 17) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").location("l").secret("s").version("1").get())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.secret(_:)", expected: 0) {
                Benchmark.consume(path.project("p").secret("a"))
            }
            Self.record("Google.SecretManager.Path.Project.Secret.addVersion(payload:)", expected: 17) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").addVersion(payload: .init()))
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Secret.get()", expected: 12) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").get())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Secret.update(_:_:)", expected: 19) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").update(.init(), .init()))
                } catch {}
            }
        }

        @Test
        func `Path calls 7`() {
            let api = Google.SecretManager.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let path = Google.SecretManager.Path(api)
            Self.record("Google.SecretManager.Path.Project.Secret.delete(etag:)", expected: 8) {
                do throws(Google.SecretManager.Failure) {
                    try await path.project("p").secret("s").delete()
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Secret.enableManagedRotation(cloudSqlSingleUserCredentials:)", expected: 17) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").enableManagedRotation())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Secret.getIamPolicy(optionsRequestedPolicyVersion:)", expected: 8) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").getIamPolicy())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Secret.rotateSecret(_:)", expected: 16) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").rotateSecret([:]))
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Secret.setIamPolicy(policy:updateMask:)", expected: 16) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").setIamPolicy(policy: .init()))
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Secret.testIamPermissions(permissions:)", expected: 14) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").testIamPermissions())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Secret.versions", expected: 0) {
                Benchmark.consume(path.project("p").secret("s").versions)
            }
            Self.record("Google.SecretManager.Path.Project.Secret.Versions.list(filter:pageSize:pageToken:)", expected: 10) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").versions.list())
                } catch {}
            }
        }

        @Test
        func `Path calls 8`() {
            let api = Google.SecretManager.API(sending: { _ in
                HTTP.Router.Response(status: .ok, headers: [], content: [Byte(bitPattern: 0x7B), Byte(bitPattern: 0x7D)])
            })
            let path = Google.SecretManager.Path(api)
            Self.record("Google.SecretManager.Path.Project.Secret.version(_:)", expected: 0) {
                Benchmark.consume(path.project("p").secret("s").version("a"))
            }
            Self.record("Google.SecretManager.Path.Project.Secret.Version.access()", expected: 11) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").version("1").access())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Secret.Version.destroy(etag:)", expected: 19) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").version("1").destroy())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Secret.Version.disable(etag:)", expected: 19) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").version("1").disable())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Secret.Version.enable(etag:)", expected: 19) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").version("1").enable())
                } catch {}
            }
            Self.record("Google.SecretManager.Path.Project.Secret.Version.get()", expected: 13) {
                do throws(Google.SecretManager.Failure) {
                    Benchmark.consume(try await path.project("p").secret("s").version("1").get())
                } catch {}
            }
        }
    }
#endif
