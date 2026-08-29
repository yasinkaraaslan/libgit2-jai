//
// This file was auto-generated using the following command:
//
// jai generate.jai
//



GIT_PATH_MAX :: 4096;

GIT_OID_SHA1_SIZE :: 20;

GIT_OID_SHA1_HEXSIZE :: GIT_OID_SHA1_SIZE * 2;

GIT_OID_SHA1_HEXZERO :: "0000000000000000000000000000000000000000";

GIT_OID_MAX_SIZE :: GIT_OID_SHA1_SIZE;

GIT_OID_MAX_HEXSIZE :: GIT_OID_SHA1_HEXSIZE;

GIT_OID_MINPREFIXLEN :: 4;

GIT_INDEXER_OPTIONS_VERSION :: 1;

GIT_ODB_OPTIONS_VERSION :: 1;

GIT_COMMIT_CREATE_OPTIONS_VERSION :: 1;

GIT_REPOSITORY_INIT_OPTIONS_VERSION :: 1;

GIT_DIFF_OPTIONS_VERSION :: 1;

GIT_DIFF_HUNK_HEADER_SIZE :: 128;

GIT_DIFF_FIND_OPTIONS_VERSION :: 1;

GIT_DIFF_PARSE_OPTIONS_VERSION :: 1;

GIT_DIFF_PATCHID_OPTIONS_VERSION :: 1;

GIT_APPLY_OPTIONS_VERSION :: 1;

GIT_ATTR_CHECK_FILE_THEN_INDEX :: 0;

GIT_ATTR_CHECK_INDEX_THEN_FILE :: 1;

GIT_ATTR_CHECK_INDEX_ONLY :: 2;

GIT_ATTR_CHECK_NO_SYSTEM :: 1 << 2;

GIT_ATTR_CHECK_INCLUDE_HEAD :: 1 << 3;

GIT_ATTR_CHECK_INCLUDE_COMMIT :: 1 << 4;

GIT_ATTR_OPTIONS_VERSION :: 1;

GIT_BLOB_FILTER_OPTIONS_VERSION :: 1;

GIT_BLAME_OPTIONS_VERSION :: 1;

GIT_CHECKOUT_OPTIONS_VERSION :: 1;

GIT_INDEX_ENTRY_NAMEMASK :: 0x0fff;

GIT_INDEX_ENTRY_STAGEMASK :: 0x3000;

GIT_INDEX_ENTRY_STAGESHIFT :: 12;

GIT_MERGE_FILE_INPUT_VERSION :: 1;

GIT_MERGE_CONFLICT_MARKER_SIZE :: 7;

GIT_MERGE_FILE_OPTIONS_VERSION :: 1;

GIT_MERGE_OPTIONS_VERSION :: 1;

GIT_CHERRYPICK_OPTIONS_VERSION :: 1;

GIT_DEFAULT_PORT :: "9418";

GIT_PROXY_OPTIONS_VERSION :: 1;

GIT_REMOTE_CREATE_OPTIONS_VERSION :: 1;

GIT_REMOTE_CALLBACKS_VERSION :: 1;

GIT_FETCH_OPTIONS_VERSION :: 1;

GIT_PUSH_OPTIONS_VERSION :: 1;

GIT_REMOTE_CONNECT_OPTIONS_VERSION :: 1;

GIT_CLONE_OPTIONS_VERSION :: 1;

GIT_DESCRIBE_DEFAULT_MAX_CANDIDATES_TAGS :: 10;

GIT_DESCRIBE_DEFAULT_ABBREVIATED_SIZE :: 7;

GIT_DESCRIBE_OPTIONS_VERSION :: 1;

GIT_DESCRIBE_FORMAT_OPTIONS_VERSION :: 1;

GIT_FILTER_OPTIONS_VERSION :: 1;

GIT_REBASE_OPTIONS_VERSION :: 1;

GIT_REVERT_OPTIONS_VERSION :: 1;

GIT_STASH_SAVE_OPTIONS_VERSION :: 1;

GIT_STASH_APPLY_OPTIONS_VERSION :: 1;

GIT_STATUS_OPTIONS_VERSION :: 1;

GIT_SUBMODULE_STATUS__IN_FLAGS :: 0x000F;

GIT_SUBMODULE_STATUS__INDEX_FLAGS :: 0x0070;

GIT_SUBMODULE_STATUS__WD_FLAGS :: 0x3F80;

GIT_SUBMODULE_UPDATE_OPTIONS_VERSION :: 1;

GIT_WORKTREE_ADD_OPTIONS_VERSION :: 1;

GIT_WORKTREE_PRUNE_OPTIONS_VERSION :: 1;

GIT_DIFF_FORMAT_EMAIL_OPTIONS_VERSION :: 1;

GIT_IDXENTRY_NAMEMASK :: GIT_INDEX_ENTRY_NAMEMASK;

GIT_IDXENTRY_STAGEMASK :: GIT_INDEX_ENTRY_STAGEMASK;

GIT_IDXENTRY_STAGESHIFT :: GIT_INDEX_ENTRY_STAGESHIFT;

GIT_IDXENTRY_EXTENDED2 :: 1 << 15;

GIT_IDXENTRY_UPDATE :: 1 << 0;

GIT_IDXENTRY_REMOVE :: 1 << 1;

GIT_IDXENTRY_UPTODATE :: 1 << 2;

GIT_IDXENTRY_ADDED :: 1 << 3;

GIT_IDXENTRY_HASHED :: 1 << 4;

GIT_IDXENTRY_UNHASHED :: 1 << 5;

GIT_IDXENTRY_WT_REMOVE :: 1 << 6;

GIT_IDXENTRY_CONFLICTED :: 1 << 7;

GIT_IDXENTRY_UNPACKED :: 1 << 8;

GIT_IDXENTRY_NEW_SKIP_WORKTREE :: 1 << 9;

git_otype :: git_object_t;

GIT_OBJ__EXT1 :: 0;

GIT_OBJ__EXT2 :: 5;

git_ref_t :: git_reference_t;

git_reference_normalize_t :: git_reference_format_t;

git_credtype_t :: git_credential_t;

GIT_OID_RAWSZ :: GIT_OID_SHA1_SIZE;

GIT_OID_HEXSZ :: GIT_OID_SHA1_HEXSIZE;

GIT_OID_HEX_ZERO :: GIT_OID_SHA1_HEXZERO;

git_remote_completion_type :: git_remote_completion_t;

LIBGIT2_VER_MAJOR :: LIBGIT2_VERSION_MAJOR;
LIBGIT2_VER_MINOR :: LIBGIT2_VERSION_MINOR;
LIBGIT2_VER_REVISION :: LIBGIT2_VERSION_REVISION;
LIBGIT2_VER_PATCH :: LIBGIT2_VERSION_PATCH;

GIT_EMAIL_CREATE_OPTIONS_VERSION :: 1;

GIT_ODB_BACKEND_PACK_OPTIONS_VERSION :: 1;

GIT_ODB_BACKEND_LOOSE_OPTIONS_VERSION :: 1;

LIBGIT2_VERSION :: "1.9.7";

LIBGIT2_VERSION_MAJOR :: 1;

LIBGIT2_VERSION_MINOR :: 9;

LIBGIT2_VERSION_REVISION :: 7;

LIBGIT2_VERSION_PATCH :: 0;

LIBGIT2_SOVERSION :: "1.9";

LIBGIT2_VERSION_NUMBER :: (LIBGIT2_VERSION_MAJOR * 1000000) + (LIBGIT2_VERSION_MINOR * 10000) + (LIBGIT2_VERSION_REVISION * 100);

/**
* Return the version of the libgit2 library
* being currently used.
*
* @param major Store the major version number
* @param minor Store the minor version number
* @param rev Store the revision (patch) number
* @return 0 on success or an error code on failure
*/
git_libgit2_version :: (major: *s32, minor: *s32, rev: *s32) -> s32 #foreign libgit2;

/**
* Return the prerelease state of the libgit2 library currently being
* used.  For nightly builds during active development, this will be
* "alpha".  Releases may have a "beta" or release candidate ("rc1",
* "rc2", etc) prerelease.  For a final release, this function returns
* NULL.
*
* @return the name of the prerelease state or NULL
*/
git_libgit2_prerelease :: () -> *u8 #foreign libgit2;

/**
* Configurable features of libgit2; either optional settings (like
* threading), or features that can be enabled by one of a number of
* different backend "providers" (like HTTPS, which can be provided by
* OpenSSL, mbedTLS, or system libraries).
*/
git_feature_t :: enum s32 {
    THREADS        :: 1;

    HTTPS          :: 2;

    SSH            :: 4;

    NSEC           :: 8;

    HTTP_PARSER    :: 16;

    REGEX          :: 32;

    I18N           :: 64;

    AUTH_NTLM      :: 128;

    AUTH_NEGOTIATE :: 256;

    COMPRESSION    :: 512;

    SHA1           :: 1024;

    SHA256         :: 2048;
}

/**
* Query compile time options for libgit2.
*
* @return A combination of GIT_FEATURE_* values.
*/
git_libgit2_features :: () -> s32 #foreign libgit2;

/**
* Query the backend details for the compile-time feature in libgit2.
*
* This will return the "backend" for the feature, which is useful for
* things like HTTPS or SSH support, that can have multiple backends
* that could be compiled in.
*
* For example, when libgit2 is compiled with dynamic OpenSSL support,
* the feature backend will be `openssl-dynamic`. The feature backend
* names reflect the compilation options specified to the build system
* (though in all lower case). The backend _may_ be "builtin" for
* features that are provided by libgit2 itself.
*
* If the feature is not supported by the library, this API returns
* `NULL`.
*
* @param feature the feature to query details for
* @return the provider details, or NULL if the feature is not supported
*/
git_libgit2_feature_backend :: (feature: git_feature_t) -> *u8 #foreign libgit2;

/**
* Global library options
*
* These are used to select which global option to set or get and are
* used in `git_libgit2_opts()`.
*/
git_libgit2_opt_t :: enum s32 {
    GET_MWINDOW_SIZE                    :: 0;
    SET_MWINDOW_SIZE                    :: 1;
    GET_MWINDOW_MAPPED_LIMIT            :: 2;
    SET_MWINDOW_MAPPED_LIMIT            :: 3;
    GET_SEARCH_PATH                     :: 4;
    SET_SEARCH_PATH                     :: 5;
    SET_CACHE_OBJECT_LIMIT              :: 6;
    SET_CACHE_MAX_SIZE                  :: 7;
    ENABLE_CACHING                      :: 8;
    GET_CACHED_MEMORY                   :: 9;
    GET_TEMPLATE_PATH                   :: 10;
    SET_TEMPLATE_PATH                   :: 11;
    SET_SSL_CERT_LOCATIONS              :: 12;
    SET_USER_AGENT                      :: 13;
    ENABLE_STRICT_OBJECT_CREATION       :: 14;
    ENABLE_STRICT_SYMBOLIC_REF_CREATION :: 15;
    SET_SSL_CIPHERS                     :: 16;
    GET_USER_AGENT                      :: 17;
    ENABLE_OFS_DELTA                    :: 18;
    ENABLE_FSYNC_GITDIR                 :: 19;
    GET_WINDOWS_SHAREMODE               :: 20;
    SET_WINDOWS_SHAREMODE               :: 21;
    ENABLE_STRICT_HASH_VERIFICATION     :: 22;
    SET_ALLOCATOR                       :: 23;
    ENABLE_UNSAVED_INDEX_SAFETY         :: 24;
    GET_PACK_MAX_OBJECTS                :: 25;
    SET_PACK_MAX_OBJECTS                :: 26;
    DISABLE_PACK_KEEP_FILE_CHECKS       :: 27;
    ENABLE_HTTP_EXPECT_CONTINUE         :: 28;
    GET_MWINDOW_FILE_LIMIT              :: 29;
    SET_MWINDOW_FILE_LIMIT              :: 30;
    SET_ODB_PACKED_PRIORITY             :: 31;
    SET_ODB_LOOSE_PRIORITY              :: 32;
    GET_EXTENSIONS                      :: 33;
    SET_EXTENSIONS                      :: 34;
    GET_OWNER_VALIDATION                :: 35;
    SET_OWNER_VALIDATION                :: 36;
    GET_HOMEDIR                         :: 37;
    SET_HOMEDIR                         :: 38;
    SET_SERVER_CONNECT_TIMEOUT          :: 39;
    GET_SERVER_CONNECT_TIMEOUT          :: 40;
    SET_SERVER_TIMEOUT                  :: 41;
    GET_SERVER_TIMEOUT                  :: 42;
    SET_USER_AGENT_PRODUCT              :: 43;
    GET_USER_AGENT_PRODUCT              :: 44;
    ADD_SSL_X509_CERT                   :: 45;
    GET_PACK_MAX_OBJECT_SIZE            :: 46;
    SET_PACK_MAX_OBJECT_SIZE            :: 47;
}

/**
* Set or query a library global option
*
* Available options:
*
*	* opts(GIT_OPT_GET_MWINDOW_SIZE, size_t *):
*
*		> Get the maximum mmap window size
*
*	* opts(GIT_OPT_SET_MWINDOW_SIZE, size_t):
*
*		> Set the maximum mmap window size
*
*	* opts(GIT_OPT_GET_MWINDOW_MAPPED_LIMIT, size_t *):
*
*		> Get the maximum memory that will be mapped in total by the library
*
*	* opts(GIT_OPT_SET_MWINDOW_MAPPED_LIMIT, size_t):
*
*		> Set the maximum amount of memory that can be mapped at any time
*		> by the library
*
*	* opts(GIT_OPT_GET_MWINDOW_FILE_LIMIT, size_t *):
*
*		> Get the maximum number of files that will be mapped at any time by the
*		> library
*
*	* opts(GIT_OPT_SET_MWINDOW_FILE_LIMIT, size_t):
*
*		> Set the maximum number of files that can be mapped at any time
*		> by the library. The default (0) is unlimited.
*
*	* opts(GIT_OPT_GET_SEARCH_PATH, int level, git_buf *buf)
*
*		> Get the search path for a given level of config data.  "level" must
*		> be one of `GIT_CONFIG_LEVEL_SYSTEM`, `GIT_CONFIG_LEVEL_GLOBAL`,
*		> `GIT_CONFIG_LEVEL_XDG`, or `GIT_CONFIG_LEVEL_PROGRAMDATA`.
*		> The search path is written to the `out` buffer.
*
*	* opts(GIT_OPT_SET_SEARCH_PATH, int level, const char *path)
*
*		> Set the search path for a level of config data.  The search path
*		> applied to shared attributes and ignore files, too.
*		>
*		> - `path` lists directories delimited by GIT_PATH_LIST_SEPARATOR.
*		>   Pass NULL to reset to the default (generally based on environment
*		>   variables).  Use magic path `$PATH` to include the old value
*		>   of the path (if you want to prepend or append, for instance).
*		>
*		> - `level` must be `GIT_CONFIG_LEVEL_SYSTEM`,
*		>   `GIT_CONFIG_LEVEL_GLOBAL`, `GIT_CONFIG_LEVEL_XDG`, or
*		>   `GIT_CONFIG_LEVEL_PROGRAMDATA`.
*
*	* opts(GIT_OPT_SET_CACHE_OBJECT_LIMIT, git_object_t type, size_t size)
*
*		> Set the maximum data size for the given type of object to be
*		> considered eligible for caching in memory.  Setting to value to
*		> zero means that that type of object will not be cached.
*		> Defaults to 0 for GIT_OBJECT_BLOB (i.e. won't cache blobs) and 4k
*		> for GIT_OBJECT_COMMIT, GIT_OBJECT_TREE, and GIT_OBJECT_TAG.
*
*	* opts(GIT_OPT_SET_CACHE_MAX_SIZE, ssize_t max_storage_bytes)
*
*		> Set the maximum total data size that will be cached in memory
*		> across all repositories before libgit2 starts evicting objects
*		> from the cache.  This is a soft limit, in that the library might
*		> briefly exceed it, but will start aggressively evicting objects
*		> from cache when that happens.  The default cache size is 256MB.
*
*	* opts(GIT_OPT_ENABLE_CACHING, int enabled)
*
*		> Enable or disable caching completely.
*		>
*		> Because caches are repository-specific, disabling the cache
*		> cannot immediately clear all cached objects, but each cache will
*		> be cleared on the next attempt to update anything in it.
*
*	* opts(GIT_OPT_GET_CACHED_MEMORY, ssize_t *current, ssize_t *allowed)
*
*		> Get the current bytes in cache and the maximum that would be
*		> allowed in the cache.
*
*	* opts(GIT_OPT_GET_TEMPLATE_PATH, git_buf *out)
*
*		> Get the default template path.
*		> The path is written to the `out` buffer.
*
*	* opts(GIT_OPT_SET_TEMPLATE_PATH, const char *path)
*
*		> Set the default template path.
*		>
*		> - `path` directory of template.
*
*	* opts(GIT_OPT_SET_SSL_CERT_LOCATIONS, const char *file, const char *path)
*
*		> Set the SSL certificate-authority locations.
*		>
*		> - `file` is the location of a file containing several
*		>   certificates concatenated together.
*		> - `path` is the location of a directory holding several
*		>   certificates, one per file.
*		>
*		> Calling `GIT_OPT_ADD_SSL_X509_CERT` may override the
*		> data in `path`.
*		>
* 		> Either parameter may be `NULL`, but not both.
*
*  * opts(GIT_OPT_ADD_SSL_X509_CERT, const X509 *cert)
*
*		> Add a raw X509 certificate into the SSL certs store.
*		> This certificate is only used by libgit2 invocations
*		> during the application lifetime and is not persisted
*		> to disk. This certificate cannot be removed from the
*		> application once is has been added.
*		>
*		> - `cert` is the raw X509 cert will be added to cert store.
*
*	* opts(GIT_OPT_SET_USER_AGENT, const char *user_agent)
*
*		> Set the value of the comment section of the User-Agent header.
*		> This can be information about your product and its version.
*		> By default this is "libgit2" followed by the libgit2 version.
*		>
*		> This value will be appended to User-Agent _product_, which
*		> is typically set to "git/2.0".
*		>
*		> Set to the empty string ("") to not send any information in the
*		> comment section, or set to NULL to restore the default.
*
*	* opts(GIT_OPT_GET_USER_AGENT, git_buf *out)
*
*		> Get the value of the User-Agent header.
*		> The User-Agent is written to the `out` buffer.
*
*	* opts(GIT_OPT_SET_USER_AGENT_PRODUCT, const char *user_agent_product)
*
*		> Set the value of the product portion of the User-Agent header.
*		> This defaults to "git/2.0", for compatibility with other git
*		> clients. It is recommended to keep this as git/<version> for
*		> compatibility with servers that do user-agent detection.
*		>
*		> Set to the empty string ("") to not send any user-agent string,
*		> or set to NULL to restore the default.
*
*	* opts(GIT_OPT_GET_USER_AGENT_PRODUCT, git_buf *out)
*
*		> Get the value of the User-Agent product header.
*		> The User-Agent product is written to the `out` buffer.
*
*	* opts(GIT_OPT_SET_WINDOWS_SHAREMODE, unsigned long value)
*
*		> Set the share mode used when opening files on Windows.
*		> For more information, see the documentation for CreateFile.
*		> The default is: FILE_SHARE_READ | FILE_SHARE_WRITE.  This is
*		> ignored and unused on non-Windows platforms.
*
*	* opts(GIT_OPT_GET_WINDOWS_SHAREMODE, unsigned long *value)
*
*		> Get the share mode used when opening files on Windows.
*
*	* opts(GIT_OPT_ENABLE_STRICT_OBJECT_CREATION, int enabled)
*
*		> Enable strict input validation when creating new objects
*		> to ensure that all inputs to the new objects are valid.  For
*		> example, when this is enabled, the parent(s) and tree inputs
*		> will be validated when creating a new commit.  This defaults
*		> to enabled.
*
*	* opts(GIT_OPT_ENABLE_STRICT_SYMBOLIC_REF_CREATION, int enabled)
*
*		> Validate the target of a symbolic ref when creating it.  For
*		> example, `foobar` is not a valid ref, therefore `foobar` is
*		> not a valid target for a symbolic ref by default, whereas
*		> `refs/heads/foobar` is.  Disabling this bypasses validation
*		> so that an arbitrary strings such as `foobar` can be used
*		> for a symbolic ref target.  This defaults to enabled.
*
*	* opts(GIT_OPT_SET_SSL_CIPHERS, const char *ciphers)
*
*		> Set the SSL ciphers use for HTTPS connections.
*		>
*		> - `ciphers` is the list of ciphers that are eanbled.
*
*	* opts(GIT_OPT_ENABLE_OFS_DELTA, int enabled)
*
*		> Enable or disable the use of "offset deltas" when creating packfiles,
*		> and the negotiation of them when talking to a remote server.
*		> Offset deltas store a delta base location as an offset into the
*		> packfile from the current location, which provides a shorter encoding
*		> and thus smaller resultant packfiles.
*		> Packfiles containing offset deltas can still be read.
*		> This defaults to enabled.
*
*	* opts(GIT_OPT_ENABLE_FSYNC_GITDIR, int enabled)
*
*		> Enable synchronized writes of files in the gitdir using `fsync`
*		> (or the platform equivalent) to ensure that new object data
*		> is written to permanent storage, not simply cached.  This
*		> defaults to disabled.
*
*	 opts(GIT_OPT_ENABLE_STRICT_HASH_VERIFICATION, int enabled)
*
*		> Enable strict verification of object hashsums when reading
*		> objects from disk. This may impact performance due to an
*		> additional checksum calculation on each object. This defaults
*		> to enabled.
*
*	 opts(GIT_OPT_SET_ALLOCATOR, git_allocator *allocator)
*
*		> Set the memory allocator to a different memory allocator. This
*		> allocator will then be used to make all memory allocations for
*		> libgit2 operations.  If the given `allocator` is NULL, then the
*		> system default will be restored.
*
*	 opts(GIT_OPT_ENABLE_UNSAVED_INDEX_SAFETY, int enabled)
*
*		> Ensure that there are no unsaved changes in the index before
*		> beginning any operation that reloads the index from disk (eg,
*		> checkout).  If there are unsaved changes, the instruction will
*		> fail.  (Using the FORCE flag to checkout will still overwrite
*		> these changes.)
*
*	 opts(GIT_OPT_GET_PACK_MAX_OBJECTS, size_t *out)
*
*		> Get the maximum number of objects libgit2 will allow in a pack
*		> file when downloading a pack file from a remote. This can be
*		> used to limit maximum memory usage when fetching from an untrusted
*		> remote.
*
*	 opts(GIT_OPT_SET_PACK_MAX_OBJECTS, size_t objects)
*
*		> Set the maximum number of objects libgit2 will allow in a pack
*		> file when downloading a pack file from a remote.
*
*	 opts(GIT_OPT_DISABLE_PACK_KEEP_FILE_CHECKS, int enabled)
*		> This will cause .keep file existence checks to be skipped when
*		> accessing packfiles, which can help performance with remote filesystems.
*
*	 opts(GIT_OPT_ENABLE_HTTP_EXPECT_CONTINUE, int enabled)
*		> When connecting to a server using NTLM or Negotiate
*		> authentication, use expect/continue when POSTing data.
*		> This option is not available on Windows.
*
*   opts(GIT_OPT_SET_ODB_PACKED_PRIORITY, int priority)
*      > Override the default priority of the packed ODB backend which
*      > is added when default backends are assigned to a repository
*
*   opts(GIT_OPT_SET_ODB_LOOSE_PRIORITY, int priority)
*      > Override the default priority of the loose ODB backend which
*      > is added when default backends are assigned to a repository
*
*   opts(GIT_OPT_GET_EXTENSIONS, git_strarray *out)
*      > Returns the list of git extensions that are supported.  This
*      > is the list of built-in extensions supported by libgit2 and
*      > custom extensions that have been added with
*      > `GIT_OPT_SET_EXTENSIONS`.  Extensions that have been negated
*      > will not be returned.  The returned list should be released
*      > with `git_strarray_dispose`.
*
*   opts(GIT_OPT_SET_EXTENSIONS, const char **extensions, size_t len)
*      > Set that the given git extensions are supported by the caller.
*      > Extensions supported by libgit2 may be negated by prefixing
*      > them with a `!`.  For example: setting extensions to
*      > { "!noop", "newext" } indicates that the caller does not want
*      > to support repositories with the `noop` extension but does want
*      > to support repositories with the `newext` extension.
*
*   opts(GIT_OPT_GET_OWNER_VALIDATION, int *enabled)
*      > Gets the owner validation setting for repository
*      > directories.
*
*   opts(GIT_OPT_SET_OWNER_VALIDATION, int enabled)
*      > Set that repository directories should be owned by the current
*      > user. The default is to validate ownership.
*
*   opts(GIT_OPT_GET_HOMEDIR, git_buf *out)
*      > Gets the current user's home directory, as it will be used
*      > for file lookups. The path is written to the `out` buffer.
*
*   opts(GIT_OPT_SET_HOMEDIR, const char *path)
*      > Sets the directory used as the current user's home directory,
*      > for file lookups.
*      >
*      > - `path` directory of home directory.
*
*   opts(GIT_OPT_GET_SERVER_CONNECT_TIMEOUT, int *timeout)
*      > Gets the timeout (in milliseconds) to attempt connections to
*      > a remote server.
*
*   opts(GIT_OPT_SET_SERVER_CONNECT_TIMEOUT, int timeout)
*      > Sets the timeout (in milliseconds) to attempt connections to
*      > a remote server. Set to 0 to use the system default. Note that
*      > this may not be able to be configured longer than the system
*      > default, typically 75 seconds.
*
*   opts(GIT_OPT_GET_SERVER_TIMEOUT, int *timeout)
*      > Gets the timeout (in milliseconds) for reading from and writing
*      > to a remote server.
*
*   opts(GIT_OPT_SET_SERVER_TIMEOUT, int timeout)
*      > Sets the timeout (in milliseconds) for reading from and writing
*      > to a remote server. Set to 0 to use the system default.
*
*   opts(GIT_OPT_GET_PACK_MAX_OBJECT_SIZE, size_t *out)
*      > Gets the maximum size of a declared packfile object. This can
*      > be used to limit maximum memory usage when fetching from a
*      > remote.
*
*   opts(GIT_OPT_SET_PACK_MAX_OBJECT_SIZE, size_t object_size)
*      > Set the maximum size of an object that libgit2 will allow in
*      > a pack file when downloading a pack file from a remote.
*      > The default is 2 GiB.
*
* @param option Option key
* @return 0 on success, <0 on failure
*/
git_libgit2_opts :: (option: s32, __args: ..Any) -> s32 #foreign libgit2;

git_off_t :: s64;
git_time_t :: s64;

/** The maximum size of an object */
git_object_size_t :: u64;

/**
* A data buffer for exporting data from libgit2
*
* Sometimes libgit2 wants to return an allocated data buffer to the
* caller and have the caller take responsibility for freeing that memory.
* To make ownership clear in these cases, libgit2 uses  `git_buf` to
* return this data.  Callers should use `git_buf_dispose()` to release
* the memory when they are done.
*
* A `git_buf` contains a pointer to a NUL-terminated C string, and
* the length of the string (not including the NUL terminator).
*/
git_buf :: struct {
    /**
    * The buffer contents.  `ptr` points to the start of the buffer
    * being returned.  The buffer's length (in bytes) is specified
    * by the `size` member of the structure, and contains a NUL
    * terminator at position `(size + 1)`.
    */
    ptr:      *u8;

    /**
    * This field is reserved and unused.
    */
    reserved: u64;

    /**
    * The length (in bytes) of the buffer pointed to by `ptr`,
    * not including a NUL terminator.
    */
    size:     u64;
}

/**
* Free the memory referred to by the git_buf.
*
* Note that this does not free the `git_buf` itself, just the memory
* pointed to by `buffer->ptr`.
*
* @param buffer The buffer to deallocate
*/
git_buf_dispose :: (buffer: *git_buf) -> void #foreign libgit2;

/** The type of object id. */
git_oid_t :: enum s32 {
    GIT_OID_SHA1 :: 1;
}

/** Unique identity of any object (commit, tree, blob, tag). */
git_oid :: struct {
    /** raw binary formatted id */
    id: [20] u8;
}

/**
* Parse a hex formatted object id into a git_oid.
*
* The appropriate number of bytes for the given object ID type will
* be read from the string - 40 bytes for SHA1, 64 bytes for SHA256.
* The given string need not be NUL terminated.
*
* @param out oid structure the result is written into.
* @param str input hex string; must be pointing at the start of
*		the hex sequence and have at least the number of bytes
*		needed for an oid encoded in hex (40 bytes for sha1,
*		256 bytes for sha256).
* @return 0 or an error code
*/
git_oid_fromstr :: (out: *git_oid, str: *u8) -> s32 #foreign libgit2;

/**
* Parse a hex formatted NUL-terminated string into a git_oid.
*
* @param out oid structure the result is written into.
* @param str input hex string; must be null-terminated.
* @return 0 or an error code
*/
git_oid_fromstrp :: (out: *git_oid, str: *u8) -> s32 #foreign libgit2;

/**
* Parse N characters of a hex formatted object id into a git_oid.
*
* If N is odd, the last byte's high nibble will be read in and the
* low nibble set to zero.
*
* @param out oid structure the result is written into.
* @param str input hex string of at least size `length`
* @param length length of the input string
* @return 0 or an error code
*/
git_oid_fromstrn :: (out: *git_oid, str: *u8, length: u64) -> s32 #foreign libgit2;

/**
* Copy an already raw oid into a git_oid structure.
*
* @param out oid structure the result is written into.
* @param raw the raw input bytes to be copied.
* @return 0 on success or error code
*/
git_oid_fromraw :: (out: *git_oid, raw: *u8) -> s32 #foreign libgit2;

/**
* Format a git_oid into a hex string.
*
* @param out output hex string; must be pointing at the start of
*		the hex sequence and have at least the number of bytes
*		needed for an oid encoded in hex (40 bytes for SHA1,
*		64 bytes for SHA256). Only the oid digits are written;
*		a '\\0' terminator must be added by the caller if it is
*		required.
* @param id oid structure to format.
* @return 0 on success or error code
*/
git_oid_fmt :: (out: *u8, id: *git_oid) -> s32 #foreign libgit2;

/**
* Format a git_oid into a partial hex string.
*
* @param out output hex string; you say how many bytes to write.
*		If the number of bytes is > GIT_OID_SHA1_HEXSIZE, extra bytes
*		will be zeroed; if not, a '\0' terminator is NOT added.
* @param n number of characters to write into out string
* @param id oid structure to format.
* @return 0 on success or error code
*/
git_oid_nfmt :: (out: *u8, n: u64, id: *git_oid) -> s32 #foreign libgit2;

/**
* Format a git_oid into a loose-object path string.
*
* The resulting string is "aa/...", where "aa" is the first two
* hex digits of the oid and "..." is the remaining 38 digits.
*
* @param out output hex string; must be pointing at the start of
*		the hex sequence and have at least the number of bytes
*		needed for an oid encoded in hex (41 bytes for SHA1,
*		65 bytes for SHA256). Only the oid digits are written;
*		a '\\0' terminator must be added by the caller if it
*		is required.
* @param id oid structure to format.
* @return 0 on success, non-zero callback return value, or error code
*/
git_oid_pathfmt :: (out: *u8, id: *git_oid) -> s32 #foreign libgit2;

/**
* Format a git_oid into a statically allocated c-string.
*
* The c-string is owned by the library and should not be freed
* by the user. If libgit2 is built with thread support, the string
* will be stored in TLS (i.e. one buffer per thread) to allow for
* concurrent calls of the function.
*
* @param oid The oid structure to format
* @return the c-string or NULL on failure
*/
git_oid_tostr_s :: (oid: *git_oid) -> *u8 #foreign libgit2;

/**
* Format a git_oid into a buffer as a hex format c-string.
*
* If the buffer is smaller than the size of a hex-formatted oid string
* plus an additional byte (GIT_OID_SHA_HEXSIZE + 1 for SHA1 or
* GIT_OID_SHA256_HEXSIZE + 1 for SHA256), then the resulting
* oid c-string will be truncated to n-1 characters (but will still be
* NUL-byte terminated).
*
* If there are any input parameter errors (out == NULL, n == 0, oid ==
* NULL), then a pointer to an empty string is returned, so that the
* return value can always be printed.
*
* @param out the buffer into which the oid string is output.
* @param n the size of the out buffer.
* @param id the oid structure to format.
* @return the out buffer pointer, assuming no input parameter
*			errors, otherwise a pointer to an empty string.
*/
git_oid_tostr :: (out: *u8, n: u64, id: *git_oid) -> *u8 #foreign libgit2;

/**
* Copy an oid from one structure to another.
*
* @param out oid structure the result is written into.
* @param src oid structure to copy from.
* @return 0 on success or error code
*/
git_oid_cpy :: (out: *git_oid, src: *git_oid) -> s32 #foreign libgit2;

/**
* Compare two oid structures.
*
* @param a first oid structure.
* @param b second oid structure.
* @return <0, 0, >0 if a < b, a == b, a > b.
*/
git_oid_cmp :: (a: *git_oid, b: *git_oid) -> s32 #foreign libgit2;

/**
* Compare two oid structures for equality
*
* @param a first oid structure.
* @param b second oid structure.
* @return true if equal, false otherwise
*/
git_oid_equal :: (a: *git_oid, b: *git_oid) -> s32 #foreign libgit2;

/**
* Compare the first 'len' hexadecimal characters (packets of 4 bits)
* of two oid structures.
*
* @param a first oid structure.
* @param b second oid structure.
* @param len the number of hex chars to compare
* @return 0 in case of a match
*/
git_oid_ncmp :: (a: *git_oid, b: *git_oid, len: u64) -> s32 #foreign libgit2;

/**
* Check if an oid equals an hex formatted object id.
*
* @param id oid structure.
* @param str input hex string of an object id.
* @return 0 in case of a match, -1 otherwise.
*/
git_oid_streq :: (id: *git_oid, str: *u8) -> s32 #foreign libgit2;

/**
* Compare an oid to an hex formatted object id.
*
* @param id oid structure.
* @param str input hex string of an object id.
* @return -1 if str is not valid, <0 if id sorts before str,
*         0 if id matches str, >0 if id sorts after str.
*/
git_oid_strcmp :: (id: *git_oid, str: *u8) -> s32 #foreign libgit2;

/**
* Check is an oid is all zeros.
*
* @param id the object ID to check
* @return 1 if all zeros, 0 otherwise.
*/
git_oid_is_zero :: (id: *git_oid) -> s32 #foreign libgit2;

git_oid_shorten :: struct {}

/**
* Create a new OID shortener.
*
* The OID shortener is used to process a list of OIDs
* in text form and return the shortest length that would
* uniquely identify all of them.
*
* E.g. look at the result of `git log --abbrev`.
*
* @param min_length The minimal length for all identifiers,
*		which will be used even if shorter OIDs would still
*		be unique.
*	@return a `git_oid_shorten` instance, NULL if OOM
*/
git_oid_shorten_new :: (min_length: u64) -> *git_oid_shorten #foreign libgit2;

/**
* Add a new OID to set of shortened OIDs and calculate
* the minimal length to uniquely identify all the OIDs in
* the set.
*
* The OID is expected to be a 40-char hexadecimal string.
* The OID is owned by the user and will not be modified
* or freed.
*
* For performance reasons, there is a hard-limit of how many
* OIDs can be added to a single set (around ~32000, assuming
* a mostly randomized distribution), which should be enough
* for any kind of program, and keeps the algorithm fast and
* memory-efficient.
*
* Attempting to add more than those OIDs will result in a
* GIT_ERROR_INVALID error
*
* @param os a `git_oid_shorten` instance
* @param text_id an OID in text form
* @return the minimal length to uniquely identify all OIDs
*		added so far to the set; or an error code (<0) if an
*		error occurs.
*/
git_oid_shorten_add :: (os: *git_oid_shorten, text_id: *u8) -> s32 #foreign libgit2;

/**
* Free an OID shortener instance
*
* @param os a `git_oid_shorten` instance
*/
git_oid_shorten_free :: (os: *git_oid_shorten) -> void #foreign libgit2;

/** Basic type (loose or packed) of any Git object. */
git_object_t :: enum s32 {
    ANY       :: -2;
    INVALID   :: -1;
    COMMIT    :: 1;
    TREE      :: 2;
    BLOB      :: 3;
    TAG       :: 4;
    OFS_DELTA :: 6;
    REF_DELTA :: 7;
}

git_odb :: struct {}

git_odb_backend :: struct {}

git_odb_object :: struct {}

git_midx_writer :: struct {}

git_refdb :: struct {}

git_refdb_backend :: struct {}

git_commit_graph :: struct {}

git_commit_graph_writer :: struct {}

git_repository :: struct {}

git_worktree :: struct {}

git_object :: struct {}

git_revwalk :: struct {}

git_tag :: struct {}

git_blob :: struct {}

git_commit :: struct {}

git_tree_entry :: struct {}

git_tree :: struct {}

git_treebuilder :: struct {}

git_index :: struct {}

git_index_iterator :: struct {}

git_index_conflict_iterator :: struct {}

git_config :: struct {}

git_config_backend :: struct {}

git_reflog_entry :: struct {}

git_reflog :: struct {}

git_note :: struct {}

git_packbuilder :: struct {}

/** Time in a signature */
git_time :: struct {
    time:   git_time_t; /**< time in seconds from epoch */
    offset: s32; /**< timezone offset, in minutes */
    sign:   u8; /**< indicator for questionable '-0000' offsets in signature */
}

/** An action signature (e.g. for committers, taggers, etc) */
git_signature :: struct {
    name:  *u8; /**< full name of the author */
    email: *u8; /**< email of the author */
    when:  git_time; /**< time when the action happened */
}

git_reference :: struct {}

git_reference_iterator :: struct {}

git_transaction :: struct {}

git_annotated_commit :: struct {}

git_status_list :: struct {}

git_rebase :: struct {}

/** Basic type of any Git reference. */
git_reference_t :: enum s32 {
    INVALID  :: 0;
    DIRECT   :: 1;
    SYMBOLIC :: 2;
    ALL      :: 3;
}

/** Basic type of any Git branch. */
git_branch_t :: enum s32 {
    LOCAL  :: 1;
    REMOTE :: 2;
    ALL    :: 3;
}

/** Valid modes for index and tree entries. */
git_filemode_t :: enum s32 {
    UNREADABLE      :: 0;
    TREE            :: 16384;
    BLOB            :: 33188;
    BLOB_EXECUTABLE :: 33261;
    LINK            :: 40960;
    COMMIT          :: 57344;
}

git_refspec :: struct {}

git_remote :: struct {}

git_transport :: struct {}

git_push :: struct {}

git_submodule :: struct {}

/**
* Submodule update values
*
* These values represent settings for the `submodule.$name.update`
* configuration value which says how to handle `git submodule update` for
* this submodule.  The value is usually set in the ".gitmodules" file and
* copied to ".git/config" when the submodule is initialized.
*
* You can override this setting on a per-submodule basis with
* `git_submodule_set_update()` and write the changed value to disk using
* `git_submodule_save()`.  If you have overwritten the value, you can
* revert it by passing `GIT_SUBMODULE_UPDATE_RESET` to the set function.
*
* The values are:
*
* - GIT_SUBMODULE_UPDATE_CHECKOUT: the default; when a submodule is
*   updated, checkout the new detached HEAD to the submodule directory.
* - GIT_SUBMODULE_UPDATE_REBASE: update by rebasing the current checked
*   out branch onto the commit from the superproject.
* - GIT_SUBMODULE_UPDATE_MERGE: update by merging the commit in the
*   superproject into the current checkout out branch of the submodule.
* - GIT_SUBMODULE_UPDATE_NONE: do not update this submodule even when
*   the commit in the superproject is updated.
* - GIT_SUBMODULE_UPDATE_DEFAULT: not used except as static initializer
*   when we don't want any particular update rule to be specified.
*/
git_submodule_update_t :: enum s32 {
    CHECKOUT :: 1;
    REBASE   :: 2;
    MERGE    :: 3;
    NONE     :: 4;

    DEFAULT  :: 0;
}

/**
* Submodule ignore values
*
* These values represent settings for the `submodule.$name.ignore`
* configuration value which says how deeply to look at the working
* directory when getting submodule status.
*
* You can override this value in memory on a per-submodule basis with
* `git_submodule_set_ignore()` and can write the changed value to disk
* with `git_submodule_save()`.  If you have overwritten the value, you
* can revert to the on disk value by using `GIT_SUBMODULE_IGNORE_RESET`.
*
* The values are:
*
* - GIT_SUBMODULE_IGNORE_UNSPECIFIED: use the submodule's configuration
* - GIT_SUBMODULE_IGNORE_NONE: don't ignore any change - i.e. even an
*   untracked file, will mark the submodule as dirty.  Ignored files are
*   still ignored, of course.
* - GIT_SUBMODULE_IGNORE_UNTRACKED: ignore untracked files; only changes
*   to tracked files, or the index or the HEAD commit will matter.
* - GIT_SUBMODULE_IGNORE_DIRTY: ignore changes in the working directory,
*   only considering changes if the HEAD of submodule has moved from the
*   value in the superproject.
* - GIT_SUBMODULE_IGNORE_ALL: never check if the submodule is dirty
* - GIT_SUBMODULE_IGNORE_DEFAULT: not used except as static initializer
*   when we don't want any particular ignore rule to be specified.
*/
git_submodule_ignore_t :: enum s32 {
    UNSPECIFIED :: -1;

    NONE        :: 1;
    UNTRACKED   :: 2;
    DIRTY       :: 3;
    ALL         :: 4;
}

/**
* Options for submodule recurse.
*
* Represent the value of `submodule.$name.fetchRecurseSubmodules`
*
* * GIT_SUBMODULE_RECURSE_NO    - do no recurse into submodules
* * GIT_SUBMODULE_RECURSE_YES   - recurse into submodules
* * GIT_SUBMODULE_RECURSE_ONDEMAND - recurse into submodules only when
*                                    commit not already in local clone
*/
git_submodule_recurse_t :: enum s32 {
    NO       :: 0;
    YES      :: 1;
    ONDEMAND :: 2;
}

/** A type to write in a streaming fashion, for example, for filters. */
git_writestream :: struct {
    write: #type (stream: *git_writestream, buffer: *u8, len: u64) -> s32 #c_call;
    close: #type (stream: *git_writestream) -> s32 #c_call;
    free:  #type (stream: *git_writestream) -> void #c_call;
}

git_mailmap :: struct {}

/** Array of object ids */
git_oidarray :: struct {
    ids:   *git_oid;
    count: u64;
}

/**
* Free the object IDs contained in an oid_array.  This method should
* be called on `git_oidarray` objects that were provided by the
* library.  Not doing so will result in a memory leak.
*
* This does not free the `git_oidarray` itself, since the library will
* never allocate that object directly itself.
*
* @param array git_oidarray from which to free oid data
*/
git_oidarray_dispose :: (array: *git_oidarray) -> void #foreign libgit2;

git_indexer :: struct {}

/**
* This structure is used to provide callers information about the
* progress of indexing a packfile, either directly or part of a
* fetch or clone that downloads a packfile.
*/
git_indexer_progress :: struct {
    /** number of objects in the packfile being indexed */
    total_objects:    u32;

    /** received objects that have been hashed */
    indexed_objects:  u32;

    /** received_objects: objects which have been downloaded */
    received_objects: u32;

    /**
    * locally-available objects that have been injected in order
    * to fix a thin pack
    */
    local_objects:    u32;

    /** number of deltas in the packfile being indexed */
    total_deltas:     u32;

    /** received deltas that have been indexed */
    indexed_deltas:   u32;

    /** size of the packfile received up to now */
    received_bytes:   u64;
}

/**
* Type for progress callbacks during indexing.  Return a value less
* than zero to cancel the indexing or download.
*
* @param stats Structure containing information about the state of the transfer
* @param payload Payload provided by caller
* @return 0 on success or an error code
*/
git_indexer_progress_cb :: #type (stats: *git_indexer_progress, payload: *void) -> s32 #c_call;

/**
* Options for indexer configuration
*/
git_indexer_options :: struct {
    version:             u32;

    /** progress_cb function to call with progress information */
    progress_cb:         git_indexer_progress_cb;

    /** progress_cb_payload payload for the progress callback */
    progress_cb_payload: *void;

    /** Do connectivity checks for the received pack */
    verify:              u8;
}

/**
* Initializes a `git_indexer_options` with default values. Equivalent to
* creating an instance with GIT_INDEXER_OPTIONS_INIT.
*
* @param opts the `git_indexer_options` struct to initialize.
* @param version Version of struct; pass `GIT_INDEXER_OPTIONS_VERSION`
* @return Zero on success; -1 on failure.
*/
git_indexer_options_init :: (opts: *git_indexer_options, version: u32) -> s32 #foreign libgit2;

/**
* Create a new indexer instance
*
* @param out where to store the indexer instance
* @param path to the directory where the packfile should be stored
* @param mode permissions to use creating packfile or 0 for defaults
* @param odb object database from which to read base objects when
* fixing thin packs. Pass NULL if no thin pack is expected (an error
* will be returned if there are bases missing)
* @param opts Optional structure containing additional options. See
* `git_indexer_options` above.
* @return 0 or an error code.
*/
git_indexer_new :: (out: **git_indexer, path: *u8, mode: u32, odb: *git_odb, opts: *git_indexer_options) -> s32 #foreign libgit2;

/**
* Add data to the indexer
*
* @param idx the indexer
* @param data the data to add
* @param size the size of the data in bytes
* @param stats stat storage
* @return 0 or an error code.
*/
git_indexer_append :: (idx: *git_indexer, data: *void, size: u64, stats: *git_indexer_progress) -> s32 #foreign libgit2;

/**
* Finalize the pack and index
*
* Resolve any pending deltas and write out the index file
*
* @param idx the indexer
* @param stats Stat storage.
* @return 0 or an error code.
*/
git_indexer_commit :: (idx: *git_indexer, stats: *git_indexer_progress) -> s32 #foreign libgit2;

/**
* Get the packfile's hash
*
* A packfile's name is derived from the sorted hashing of all object
* names. This is only correct after the index has been finalized.
*
* @deprecated use git_indexer_name
* @param idx the indexer instance
* @return the packfile's hash
*/
git_indexer_hash :: (idx: *git_indexer) -> *git_oid #foreign libgit2;

/**
* Get the unique name for the resulting packfile.
*
* The packfile's name is derived from the packfile's content.
* This is only correct after the index has been finalized.
*
* @param idx the indexer instance
* @return a NUL terminated string for the packfile name
*/
git_indexer_name :: (idx: *git_indexer) -> *u8 #foreign libgit2;

/**
* Free the indexer and its resources
*
* @param idx the indexer to free
*/
git_indexer_free :: (idx: *git_indexer) -> void #foreign libgit2;

/** Flags controlling the behavior of ODB lookup operations */
git_odb_lookup_flags_t :: enum s32 {
    GIT_ODB_LOOKUP_NO_REFRESH :: 1;
}

/**
* Function type for callbacks from git_odb_foreach.
*
* @param id an id of an object in the object database
* @param payload the payload from the initial call to git_odb_foreach
* @return 0 on success, or an error code
*/
git_odb_foreach_cb :: #type (id: *git_oid, payload: *void) -> s32 #c_call;

/** Options for configuring a loose object backend. */
git_odb_options :: struct {
    version:  u32; /**< version for the struct */

    /**
    * Type of object IDs to use for this object database, or
    * 0 for default (currently SHA1).
    */
    oid_type: git_oid_t;
}

/**
* Create a new object database with no backends.
*
* Before the ODB can be used for read/writing, a custom database
* backend must be manually added using `git_odb_add_backend()`
*
* @param[out] odb location to store the database pointer, if opened.
* @return 0 or an error code
*/
git_odb_new :: (odb: **git_odb) -> s32 #foreign libgit2;

/**
* Create a new object database and automatically add
* the two default backends:
*
*	- git_odb_backend_loose: read and write loose object files
*		from disk, assuming `objects_dir` as the Objects folder
*
*	- git_odb_backend_pack: read objects from packfiles,
*		assuming `objects_dir` as the Objects folder which
*		contains a 'pack/' folder with the corresponding data
*
* @param[out] odb_out location to store the database pointer, if opened.
*			Set to NULL if the open failed.
* @param objects_dir path of the backends' "objects" directory.
* @return 0 or an error code
*/
git_odb_open :: (odb_out: **git_odb, objects_dir: *u8) -> s32 #foreign libgit2;

/**
* Add an on-disk alternate to an existing Object DB.
*
* Note that the added path must point to an `objects`, not
* to a full repository, to use it as an alternate store.
*
* Alternate backends are always checked for objects *after*
* all the main backends have been exhausted.
*
* Writing is disabled on alternate backends.
*
* @param odb database to add the backend to
* @param path path to the objects folder for the alternate
* @return 0 on success, error code otherwise
*/
git_odb_add_disk_alternate :: (odb: *git_odb, path: *u8) -> s32 #foreign libgit2;

/**
* Close an open object database.
*
* @param db database pointer to close. If NULL no action is taken.
*/
git_odb_free :: (db: *git_odb) -> void #foreign libgit2;

/**
* Read an object from the database.
*
* This method queries all available ODB backends
* trying to read the given OID.
*
* The returned object is reference counted and
* internally cached, so it should be closed
* by the user once it's no longer in use.
*
* @param[out] obj pointer where to store the read object
* @param db database to search for the object in.
* @param id identity of the object to read.
* @return 0 if the object was read, GIT_ENOTFOUND if the object is
*         not in the database.
*/
git_odb_read :: (obj: **git_odb_object, db: *git_odb, id: *git_oid) -> s32 #foreign libgit2;

/**
* Read an object from the database, given a prefix
* of its identifier.
*
* This method queries all available ODB backends
* trying to match the 'len' first hexadecimal
* characters of the 'short_id'.
* The remaining (GIT_OID_SHA1_HEXSIZE-len)*4 bits of
* 'short_id' must be 0s.
* 'len' must be at least GIT_OID_MINPREFIXLEN,
* and the prefix must be long enough to identify
* a unique object in all the backends; the
* method will fail otherwise.
*
* The returned object is reference counted and
* internally cached, so it should be closed
* by the user once it's no longer in use.
*
* @param[out] obj pointer where to store the read object
* @param db database to search for the object in.
* @param short_id a prefix of the id of the object to read.
* @param len the length of the prefix
* @return 0 if the object was read, GIT_ENOTFOUND if the object is not in the
*         database. GIT_EAMBIGUOUS if the prefix is ambiguous
*         (several objects match the prefix)
*/
git_odb_read_prefix :: (obj: **git_odb_object, db: *git_odb, short_id: *git_oid, len: u64) -> s32 #foreign libgit2;

/**
* Read the header of an object from the database, without
* reading its full contents.
*
* The header includes the length and the type of an object.
*
* Note that most backends do not support reading only the header
* of an object, so the whole object will be read and then the
* header will be returned.
*
* @param[out] len_out pointer where to store the length
* @param[out] type_out pointer where to store the type
* @param db database to search for the object in.
* @param id identity of the object to read.
* @return 0 if the object was read, GIT_ENOTFOUND if the object is not
*         in the database.
*/
git_odb_read_header :: (len_out: *u64, type_out: *git_object_t, db: *git_odb, id: *git_oid) -> s32 #foreign libgit2;

/**
* Determine if the given object can be found in the object database.
*
* @param db database to be searched for the given object.
* @param id the object to search for.
* @return 1 if the object was found, 0 otherwise
*/
git_odb_exists :: (db: *git_odb, id: *git_oid) -> s32 #foreign libgit2;

/**
* Determine if the given object can be found in the object database, with
* extended options.
*
* @param db database to be searched for the given object.
* @param id the object to search for.
* @param flags flags affecting the lookup (see `git_odb_lookup_flags_t`)
* @return 1 if the object was found, 0 otherwise
*/
git_odb_exists_ext :: (db: *git_odb, id: *git_oid, flags: u32) -> s32 #foreign libgit2;

/**
* Determine if an object can be found in the object database by an
* abbreviated object ID.
*
* @param out The full OID of the found object if just one is found.
* @param db The database to be searched for the given object.
* @param short_id A prefix of the id of the object to read.
* @param len The length of the prefix.
* @return 0 if found, GIT_ENOTFOUND if not found, GIT_EAMBIGUOUS if multiple
*         matches were found, other value < 0 if there was a read error.
*/
git_odb_exists_prefix :: (out: *git_oid, db: *git_odb, short_id: *git_oid, len: u64) -> s32 #foreign libgit2;

/**
* The information about object IDs to query in `git_odb_expand_ids`,
* which will be populated upon return.
*/
git_odb_expand_id :: struct {
    /** The object ID to expand */
    id:     git_oid;

    /**
    * The length of the object ID (in nibbles, or packets of 4 bits; the
    * number of hex characters)
    * */
    length: u16;

    /**
    * The (optional) type of the object to search for; leave as `0` or set
    * to `GIT_OBJECT_ANY` to query for any object matching the ID.
    */
    type:   git_object_t;
}

/**
* Determine if one or more objects can be found in the object database
* by their abbreviated object ID and type.
*
* The given array will be updated in place: for each abbreviated ID that is
* unique in the database, and of the given type (if specified),
* the full object ID, object ID length (`GIT_OID_SHA1_HEXSIZE`) and type will be
* written back to the array. For IDs that are not found (or are ambiguous),
* the array entry will be zeroed.
*
* Note that since this function operates on multiple objects, the
* underlying database will not be asked to be reloaded if an object is
* not found (which is unlike other object database operations.)
*
* @param db The database to be searched for the given objects.
* @param ids An array of short object IDs to search for
* @param count The length of the `ids` array
* @return 0 on success or an error code on failure
*/
git_odb_expand_ids :: (db: *git_odb, ids: *git_odb_expand_id, count: u64) -> s32 #foreign libgit2;

/**
* Refresh the object database to load newly added files.
*
* If the object databases have changed on disk while the library
* is running, this function will force a reload of the underlying
* indexes.
*
* Use this function when you're confident that an external
* application has tampered with the ODB.
*
* NOTE that it is not necessary to call this function at all. The
* library will automatically attempt to refresh the ODB
* when a lookup fails, to see if the looked up object exists
* on disk but hasn't been loaded yet.
*
* @param db database to refresh
* @return 0 on success, error code otherwise
*/
git_odb_refresh :: (db: *git_odb) -> s32 #foreign libgit2;

/**
* List all objects available in the database
*
* The callback will be called for each object available in the
* database. Note that the objects are likely to be returned in the index
* order, which would make accessing the objects in that order inefficient.
* Return a non-zero value from the callback to stop looping.
*
* @param db database to use
* @param cb the callback to call for each object
* @param payload data to pass to the callback
* @return 0 on success, non-zero callback return value, or error code
*/
git_odb_foreach :: (db: *git_odb, cb: git_odb_foreach_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Write an object directly into the ODB
*
* This method writes a full object straight into the ODB.
* For most cases, it is preferred to write objects through a write
* stream, which is both faster and less memory intensive, specially
* for big objects.
*
* This method is provided for compatibility with custom backends
* which are not able to support streaming writes
*
* @param out pointer to store the OID result of the write
* @param odb object database where to store the object
* @param data @type `const unsigned char *` buffer with the data to store
* @param len size of the buffer
* @param type type of the data to store
* @return 0 or an error code
*/
git_odb_write :: (out: *git_oid, odb: *git_odb, data: *void, len: u64, type: git_object_t) -> s32 #foreign libgit2;

/**
* Open a stream to write an object into the ODB
*
* The type and final length of the object must be specified
* when opening the stream.
*
* The returned stream will be of type `GIT_STREAM_WRONLY`, and it
* won't be effective until `git_odb_stream_finalize_write` is called
* and returns without an error
*
* The stream must always be freed when done with `git_odb_stream_free` or
* will leak memory.
*
* @see git_odb_stream
*
* @param out pointer where to store the stream
* @param db object database where the stream will write
* @param size final size of the object that will be written
* @param type type of the object that will be written
* @return 0 if the stream was created; error code otherwise
*/
git_odb_open_wstream :: (out: **git_odb_stream, db: *git_odb, size: git_object_size_t, type: git_object_t) -> s32 #foreign libgit2;

/**
* Write to an odb stream
*
* This method will fail if the total number of received bytes exceeds the
* size declared with `git_odb_open_wstream()`
*
* @param stream the stream
* @param buffer the data to write
* @param len the buffer's length
* @return 0 if the write succeeded, error code otherwise
*/
git_odb_stream_write :: (stream: *git_odb_stream, buffer: *u8, len: u64) -> s32 #foreign libgit2;

/**
* Finish writing to an odb stream
*
* The object will take its final name and will be available to the
* odb.
*
* This method will fail if the total number of received bytes
* differs from the size declared with `git_odb_open_wstream()`
*
* @param out pointer to store the resulting object's id
* @param stream the stream
* @return 0 on success, an error code otherwise
*/
git_odb_stream_finalize_write :: (out: *git_oid, stream: *git_odb_stream) -> s32 #foreign libgit2;

/**
* Read from an odb stream
*
* Most backends don't implement streaming reads
*
* @param stream the stream
* @param buffer a user-allocated buffer to store the data in.
* @param len the buffer's length
* @return the number of bytes read if succeeded, error code otherwise
*/
git_odb_stream_read :: (stream: *git_odb_stream, buffer: *u8, len: u64) -> s32 #foreign libgit2;

/**
* Free an odb stream
*
* @param stream the stream to free
*/
git_odb_stream_free :: (stream: *git_odb_stream) -> void #foreign libgit2;

/**
* Open a stream to read an object from the ODB
*
* Note that most backends do *not* support streaming reads
* because they store their objects as compressed/delta'ed blobs.
*
* It's recommended to use `git_odb_read` instead, which is
* assured to work on all backends.
*
* The returned stream will be of type `GIT_STREAM_RDONLY` and
* will have the following methods:
*
*		- stream->read: read `n` bytes from the stream
*		- stream->free: free the stream
*
* The stream must always be free'd or will leak memory.
*
* @see git_odb_stream
*
* @param out pointer where to store the stream
* @param len pointer where to store the length of the object
* @param type pointer where to store the type of the object
* @param db object database where the stream will read from
* @param oid oid of the object the stream will read from
* @return 0 if the stream was created, error code otherwise
*/
git_odb_open_rstream :: (out: **git_odb_stream, len: *u64, type: *git_object_t, db: *git_odb, oid: *git_oid) -> s32 #foreign libgit2;

/**
* Open a stream for writing a pack file to the ODB.
*
* If the ODB layer understands pack files, then the given
* packfile will likely be streamed directly to disk (and a
* corresponding index created).  If the ODB layer does not
* understand pack files, the objects will be stored in whatever
* format the ODB layer uses.
*
* @see git_odb_writepack
*
* @param out pointer to the writepack functions
* @param db object database where the stream will read from
* @param progress_cb function to call with progress information.
* Be aware that this is called inline with network and indexing operations,
* so performance may be affected.
* @param progress_payload payload for the progress callback
* @return 0 or an error code.
*/
git_odb_write_pack :: (out: **git_odb_writepack, db: *git_odb, progress_cb: git_indexer_progress_cb, progress_payload: *void) -> s32 #foreign libgit2;

/**
* Write a `multi-pack-index` file from all the `.pack` files in the ODB.
*
* If the ODB layer understands pack files, then this will create a file called
* `multi-pack-index` next to the `.pack` and `.idx` files, which will contain
* an index of all objects stored in `.pack` files. This will allow for
* O(log n) lookup for n objects (regardless of how many packfiles there
* exist).
*
* @param db object database where the `multi-pack-index` file will be written.
* @return 0 or an error code.
*/
git_odb_write_multi_pack_index :: (db: *git_odb) -> s32 #foreign libgit2;

/**
* Determine the object-ID (sha1 or sha256 hash) of a data buffer
*
* The resulting OID will be the identifier for the data buffer as if
* the data buffer it were to written to the ODB.
*
* @param[out] oid the resulting object-ID.
* @param data data to hash
* @param len size of the data
* @param object_type of the data to hash
* @return 0 or an error code
*/
git_odb_hash :: (oid: *git_oid, data: *void, len: u64, object_type: git_object_t) -> s32 #foreign libgit2;

/**
* Read a file from disk and fill a git_oid with the object id
* that the file would have if it were written to the Object
* Database as an object of the given type (w/o applying filters).
* Similar functionality to git.git's `git hash-object` without
* the `-w` flag, however, with the --no-filters flag.
* If you need filters, see git_repository_hashfile.
*
* @param[out] oid oid structure the result is written into.
* @param path file to read and determine object id for
* @param object_type of the data to hash
* @return 0 or an error code
*/
git_odb_hashfile :: (oid: *git_oid, path: *u8, object_type: git_object_t) -> s32 #foreign libgit2;

/**
* Create a copy of an odb_object
*
* The returned copy must be manually freed with `git_odb_object_free`.
* Note that because of an implementation detail, the returned copy will be
* the same pointer as `source`: the object is internally refcounted, so the
* copy still needs to be freed twice.
*
* @param dest pointer where to store the copy
* @param source object to copy
* @return 0 or an error code
*/
git_odb_object_dup :: (dest: **git_odb_object, source: *git_odb_object) -> s32 #foreign libgit2;

/**
* Close an ODB object
*
* This method must always be called once a `git_odb_object` is no
* longer needed, otherwise memory will leak.
*
* @param object object to close
*/
git_odb_object_free :: (object: *git_odb_object) -> void #foreign libgit2;

/**
* Return the OID of an ODB object
*
* This is the OID from which the object was read from
*
* @param object the object
* @return a pointer to the OID
*/
git_odb_object_id :: (object: *git_odb_object) -> *git_oid #foreign libgit2;

/**
* Return the data of an ODB object
*
* This is the uncompressed, raw data as read from the ODB,
* without the leading header.
*
* This pointer is owned by the object and shall not be free'd.
*
* @param object the object
* @return @type `const unsigned char *` a pointer to the data
*/
git_odb_object_data :: (object: *git_odb_object) -> *void #foreign libgit2;

/**
* Return the size of an ODB object
*
* This is the real size of the `data` buffer, not the
* actual size of the object.
*
* @param object the object
* @return the size
*/
git_odb_object_size :: (object: *git_odb_object) -> u64 #foreign libgit2;

/**
* Return the type of an ODB object
*
* @param object the object
* @return the type
*/
git_odb_object_type :: (object: *git_odb_object) -> git_object_t #foreign libgit2;

/**
* Add a custom backend to an existing Object DB
*
* The backends are checked in relative ordering, based on the
* value of the `priority` parameter.
*
* Read <sys/odb_backend.h> for more information.
*
* @param odb database to add the backend to
* @param backend pointer to a git_odb_backend instance
* @param priority Value for ordering the backends queue
* @return 0 on success, error code otherwise
*/
git_odb_add_backend :: (odb: *git_odb, backend: *git_odb_backend, priority: s32) -> s32 #foreign libgit2;

/**
* Add a custom backend to an existing Object DB; this
* backend will work as an alternate.
*
* Alternate backends are always checked for objects *after*
* all the main backends have been exhausted.
*
* The backends are checked in relative ordering, based on the
* value of the `priority` parameter.
*
* Writing is disabled on alternate backends.
*
* Read <sys/odb_backend.h> for more information.
*
* @param odb database to add the backend to
* @param backend pointer to a git_odb_backend instance
* @param priority Value for ordering the backends queue
* @return 0 on success, error code otherwise
*/
git_odb_add_alternate :: (odb: *git_odb, backend: *git_odb_backend, priority: s32) -> s32 #foreign libgit2;

/**
* Get the number of ODB backend objects
*
* @param odb object database
* @return number of backends in the ODB
*/
git_odb_num_backends :: (odb: *git_odb) -> u64 #foreign libgit2;

/**
* Lookup an ODB backend object by index
*
* @param out output pointer to ODB backend at pos
* @param odb object database
* @param pos index into object database backend list
* @return 0 on success, GIT_ENOTFOUND if pos is invalid, other errors < 0
*/
git_odb_get_backend :: (out: **git_odb_backend, odb: *git_odb, pos: u64) -> s32 #foreign libgit2;

/**
* Set the git commit-graph for the ODB.
*
* After a successful call, the ownership of the cgraph parameter will be
* transferred to libgit2, and the caller should not free it.
*
* The commit-graph can also be unset by explicitly passing NULL as the cgraph
* parameter.
*
* @param odb object database
* @param cgraph the git commit-graph
* @return 0 on success; error code otherwise
*/
git_odb_set_commit_graph :: (odb: *git_odb, cgraph: *git_commit_graph) -> s32 #foreign libgit2;

/**
* Lookup a reference to one of the objects in a repository.
*
* The generated reference is owned by the repository and
* should be closed with the `git_object_free` method
* instead of free'd manually.
*
* The 'type' parameter must match the type of the object
* in the odb; the method will fail otherwise.
* The special value 'GIT_OBJECT_ANY' may be passed to let
* the method guess the object's type.
*
* @param object pointer to the looked-up object
* @param repo the repository to look up the object
* @param id the unique identifier for the object
* @param type the type of the object
* @return 0 or an error code
*/
git_object_lookup :: (object: **git_object, repo: *git_repository, id: *git_oid, type: git_object_t) -> s32 #foreign libgit2;

/**
* Lookup a reference to one of the objects in a repository,
* given a prefix of its identifier (short id).
*
* The object obtained will be so that its identifier
* matches the first 'len' hexadecimal characters
* (packets of 4 bits) of the given `id`. `len` must be
* at least `GIT_OID_MINPREFIXLEN`, and long enough to
* identify a unique object matching the prefix; otherwise
* the method will fail.
*
* The generated reference is owned by the repository and
* should be closed with the `git_object_free` method
* instead of free'd manually.
*
* The `type` parameter must match the type of the object
* in the odb; the method will fail otherwise.
* The special value `GIT_OBJECT_ANY` may be passed to let
* the method guess the object's type.
*
* @param object_out pointer where to store the looked-up object
* @param repo the repository to look up the object
* @param id a short identifier for the object
* @param len the length of the short identifier
* @param type the type of the object
* @return 0 or an error code
*/
git_object_lookup_prefix :: (object_out: **git_object, repo: *git_repository, id: *git_oid, len: u64, type: git_object_t) -> s32 #foreign libgit2;

/**
* Lookup an object that represents a tree entry.
*
* @param out buffer that receives a pointer to the object (which must be freed
*            by the caller)
* @param treeish root object that can be peeled to a tree
* @param path relative path from the root object to the desired object
* @param type type of object desired
* @return 0 on success, or an error code
*/
git_object_lookup_bypath :: (out: **git_object, treeish: *git_object, path: *u8, type: git_object_t) -> s32 #foreign libgit2;

/**
* Get the id (SHA1) of a repository object
*
* @param obj the repository object
* @return the SHA1 id
*/
git_object_id :: (obj: *git_object) -> *git_oid #foreign libgit2;

/**
* Get a short abbreviated OID string for the object
*
* This starts at the "core.abbrev" length (default 7 characters) and
* iteratively extends to a longer string if that length is ambiguous.
* The result will be unambiguous (at least until new objects are added to
* the repository).
*
* @param out Buffer to write string into
* @param obj The object to get an ID for
* @return 0 on success, <0 for error
*/
git_object_short_id :: (out: *git_buf, obj: *git_object) -> s32 #foreign libgit2;

/**
* Get the object type of an object
*
* @param obj the repository object
* @return the object's type
*/
git_object_type :: (obj: *git_object) -> git_object_t #foreign libgit2;

/**
* Get the repository that owns this object
*
* Freeing or calling `git_repository_close` on the
* returned pointer will invalidate the actual object.
*
* Any other operation may be run on the repository without
* affecting the object.
*
* @param obj the object
* @return the repository who owns this object
*/
git_object_owner :: (obj: *git_object) -> *git_repository #foreign libgit2;

/**
* Close an open object
*
* This method instructs the library to close an existing
* object; note that git_objects are owned and cached by the repository
* so the object may or may not be freed after this library call,
* depending on how aggressive is the caching mechanism used
* by the repository.
*
* IMPORTANT:
* It *is* necessary to call this method when you stop using
* an object. Failure to do so will cause a memory leak.
*
* @param object the object to close
*/
git_object_free :: (object: *git_object) -> void #foreign libgit2;

/**
* Convert an object type to its string representation.
*
* The result is a pointer to a string in static memory and
* should not be free()'ed.
*
* @param type object type to convert.
* @return the corresponding string representation.
*/
git_object_type2string :: (type: git_object_t) -> *u8 #foreign libgit2;

/**
* Convert a string object type representation to it's git_object_t.
*
* @param str the string to convert.
* @return the corresponding git_object_t.
*/
git_object_string2type :: (str: *u8) -> git_object_t #foreign libgit2;

/**
* Determine if the given git_object_t is a valid loose object type.
*
* @param type object type to test.
* @return true if the type represents a valid loose object type,
* false otherwise.
*/
git_object_typeisloose :: (type: git_object_t) -> s32 #foreign libgit2;

/**
* Recursively peel an object until an object of the specified type is met.
*
* If the query cannot be satisfied due to the object model,
* GIT_EINVALIDSPEC will be returned (e.g. trying to peel a blob to a
* tree).
*
* If you pass `GIT_OBJECT_ANY` as the target type, then the object will
* be peeled until the type changes. A tag will be peeled until the
* referenced object is no longer a tag, and a commit will be peeled
* to a tree. Any other object type will return GIT_EINVALIDSPEC.
*
* If peeling a tag we discover an object which cannot be peeled to
* the target type due to the object model, GIT_EPEEL will be
* returned.
*
* You must free the returned object.
*
* @param peeled Pointer to the peeled git_object
* @param object The object to be processed
* @param target_type The type of the requested object (a GIT_OBJECT_ value)
* @return 0 on success, GIT_EINVALIDSPEC, GIT_EPEEL, or an error code
*/
git_object_peel :: (peeled: **git_object, object: *git_object, target_type: git_object_t) -> s32 #foreign libgit2;

/**
* Create an in-memory copy of a Git object. The copy must be
* explicitly free'd or it will leak.
*
* @param dest Pointer to store the copy of the object
* @param source Original object to copy
* @return 0 or an error code
*/
git_object_dup :: (dest: **git_object, source: *git_object) -> s32 #foreign libgit2;

/**
* Analyzes a buffer of raw object content and determines its validity.
* Tree, commit, and tag objects will be parsed and ensured that they
* are valid, parseable content.  (Blobs are always valid by definition.)
* An error message will be set with an informative message if the object
* is not valid.
*
* @warning This function is experimental and its signature may change in
* the future.
*
* @param[out] valid Output pointer to set with validity of the object content
* @param buf The contents to validate
* @param len The length of the buffer
* @param object_type The type of the object in the buffer
* @return 0 on success or an error code
*/
git_object_rawcontent_is_valid :: (valid: *s32, buf: *u8, len: u64, object_type: git_object_t) -> s32 #foreign libgit2;

/**
* Lookup a commit object from a repository.
*
* The returned object should be released with `git_commit_free` when no
* longer needed.
*
* @param commit pointer to the looked up commit
* @param repo the repo to use when locating the commit.
* @param id identity of the commit to locate. If the object is
*		an annotated tag it will be peeled back to the commit.
* @return 0 or an error code
*/
git_commit_lookup :: (commit: **git_commit, repo: *git_repository, id: *git_oid) -> s32 #foreign libgit2;

/**
* Lookup a commit object from a repository, given a prefix of its
* identifier (short id).
*
* The returned object should be released with `git_commit_free` when no
* longer needed.
*
* @see git_object_lookup_prefix
*
* @param commit pointer to the looked up commit
* @param repo the repo to use when locating the commit.
* @param id identity of the commit to locate. If the object is
*		an annotated tag it will be peeled back to the commit.
* @param len the length of the short identifier
* @return 0 or an error code
*/
git_commit_lookup_prefix :: (commit: **git_commit, repo: *git_repository, id: *git_oid, len: u64) -> s32 #foreign libgit2;

/**
* Close an open commit
*
* This is a wrapper around git_object_free()
*
* IMPORTANT:
* It *is* necessary to call this method when you stop
* using a commit. Failure to do so will cause a memory leak.
*
* @param commit the commit to close
*/
git_commit_free :: (commit: *git_commit) -> void #foreign libgit2;

/**
* Get the id of a commit.
*
* @param commit a previously loaded commit.
* @return object identity for the commit.
*/
git_commit_id :: (commit: *git_commit) -> *git_oid #foreign libgit2;

/**
* Get the repository that contains the commit.
*
* @param commit A previously loaded commit.
* @return Repository that contains this commit.
*/
git_commit_owner :: (commit: *git_commit) -> *git_repository #foreign libgit2;

/**
* Get the encoding for the message of a commit,
* as a string representing a standard encoding name.
*
* The encoding may be NULL if the `encoding` header
* in the commit is missing; in that case UTF-8 is assumed.
*
* @param commit a previously loaded commit.
* @return NULL, or the encoding
*/
git_commit_message_encoding :: (commit: *git_commit) -> *u8 #foreign libgit2;

/**
* Get the full message of a commit.
*
* The returned message will be slightly prettified by removing any
* potential leading newlines.
*
* @param commit a previously loaded commit.
* @return the message of a commit
*/
git_commit_message :: (commit: *git_commit) -> *u8 #foreign libgit2;

/**
* Get the full raw message of a commit.
*
* @param commit a previously loaded commit.
* @return the raw message of a commit
*/
git_commit_message_raw :: (commit: *git_commit) -> *u8 #foreign libgit2;

/**
* Get the short "summary" of the git commit message.
*
* The returned message is the summary of the commit, comprising the
* first paragraph of the message with whitespace trimmed and squashed.
*
* @param commit a previously loaded commit.
* @return the summary of a commit or NULL on error
*/
git_commit_summary :: (commit: *git_commit) -> *u8 #foreign libgit2;

/**
* Get the long "body" of the git commit message.
*
* The returned message is the body of the commit, comprising
* everything but the first paragraph of the message. Leading and
* trailing whitespaces are trimmed.
*
* @param commit a previously loaded commit.
* @return the body of a commit or NULL when no the message only
*   consists of a summary
*/
git_commit_body :: (commit: *git_commit) -> *u8 #foreign libgit2;

/**
* Get the commit time (i.e. committer time) of a commit.
*
* @param commit a previously loaded commit.
* @return the time of a commit
*/
git_commit_time :: (commit: *git_commit) -> git_time_t #foreign libgit2;

/**
* Get the commit timezone offset (i.e. committer's preferred timezone) of a commit.
*
* @param commit a previously loaded commit.
* @return positive or negative timezone offset, in minutes from UTC
*/
git_commit_time_offset :: (commit: *git_commit) -> s32 #foreign libgit2;

/**
* Get the committer of a commit.
*
* @param commit a previously loaded commit.
* @return the committer of a commit
*/
git_commit_committer :: (commit: *git_commit) -> *git_signature #foreign libgit2;

/**
* Get the author of a commit.
*
* @param commit a previously loaded commit.
* @return the author of a commit
*/
git_commit_author :: (commit: *git_commit) -> *git_signature #foreign libgit2;

/**
* Get the committer of a commit, using the mailmap to map names and email
* addresses to canonical real names and email addresses.
*
* Call `git_signature_free` to free the signature.
*
* @param out a pointer to store the resolved signature.
* @param commit a previously loaded commit.
* @param mailmap the mailmap to resolve with. (may be NULL)
* @return 0 or an error code
*/
git_commit_committer_with_mailmap :: (out: **git_signature, commit: *git_commit, mailmap: *git_mailmap) -> s32 #foreign libgit2;

/**
* Get the author of a commit, using the mailmap to map names and email
* addresses to canonical real names and email addresses.
*
* Call `git_signature_free` to free the signature.
*
* @param out a pointer to store the resolved signature.
* @param commit a previously loaded commit.
* @param mailmap the mailmap to resolve with. (may be NULL)
* @return 0 or an error code
*/
git_commit_author_with_mailmap :: (out: **git_signature, commit: *git_commit, mailmap: *git_mailmap) -> s32 #foreign libgit2;

/**
* Get the full raw text of the commit header.
*
* @param commit a previously loaded commit
* @return the header text of the commit
*/
git_commit_raw_header :: (commit: *git_commit) -> *u8 #foreign libgit2;

/**
* Get the tree pointed to by a commit.
*
* @param tree_out pointer where to store the tree object
* @param commit a previously loaded commit.
* @return 0 or an error code
*/
git_commit_tree :: (tree_out: **git_tree, commit: *git_commit) -> s32 #foreign libgit2;

/**
* Get the id of the tree pointed to by a commit. This differs from
* `git_commit_tree` in that no attempts are made to fetch an object
* from the ODB.
*
* @param commit a previously loaded commit.
* @return the id of tree pointed to by commit.
*/
git_commit_tree_id :: (commit: *git_commit) -> *git_oid #foreign libgit2;

/**
* Get the number of parents of this commit
*
* @param commit a previously loaded commit.
* @return integer of count of parents
*/
git_commit_parentcount :: (commit: *git_commit) -> u32 #foreign libgit2;

/**
* Get the specified parent of the commit.
*
* @param out Pointer where to store the parent commit
* @param commit a previously loaded commit.
* @param n the position of the parent (from 0 to `parentcount`)
* @return 0 or an error code
*/
git_commit_parent :: (out: **git_commit, commit: *git_commit, n: u32) -> s32 #foreign libgit2;

/**
* Get the oid of a specified parent for a commit. This is different from
* `git_commit_parent`, which will attempt to load the parent commit from
* the ODB.
*
* @param commit a previously loaded commit.
* @param n the position of the parent (from 0 to `parentcount`)
* @return the id of the parent, NULL on error.
*/
git_commit_parent_id :: (commit: *git_commit, n: u32) -> *git_oid #foreign libgit2;

/**
* Get the commit object that is the <n>th generation ancestor
* of the named commit object, following only the first parents.
* The returned commit has to be freed by the caller.
*
* Passing `0` as the generation number returns another instance of the
* base commit itself.
*
* @param ancestor Pointer where to store the ancestor commit
* @param commit a previously loaded commit.
* @param n the requested generation
* @return 0 on success; GIT_ENOTFOUND if no matching ancestor exists
* or an error code
*/
git_commit_nth_gen_ancestor :: (ancestor: **git_commit, commit: *git_commit, n: u32) -> s32 #foreign libgit2;

/**
* Get an arbitrary header field
*
* @param out the buffer to fill; existing content will be
* overwritten
* @param commit the commit to look in
* @param field the header field to return
* @return 0 on succeess, GIT_ENOTFOUND if the field does not exist,
* or an error code
*/
git_commit_header_field :: (out: *git_buf, commit: *git_commit, field: *u8) -> s32 #foreign libgit2;

/**
* Extract the signature from a commit
*
* If the id is not for a commit, the error class will be
* `GIT_ERROR_INVALID`. If the commit does not have a signature, the
* error class will be `GIT_ERROR_OBJECT`.
*
* @param signature the signature block; existing content will be
* overwritten
* @param signed_data signed data; this is the commit contents minus the signature block;
* existing content will be overwritten
* @param repo the repository in which the commit exists
* @param commit_id the commit from which to extract the data
* @param field the name of the header field containing the signature
* block; pass `NULL` to extract the default 'gpgsig'
* @return 0 on success, GIT_ENOTFOUND if the id is not for a commit
* or the commit does not have a signature.
*/
git_commit_extract_signature :: (signature: *git_buf, signed_data: *git_buf, repo: *git_repository, commit_id: *git_oid, field: *u8) -> s32 #foreign libgit2;

/**
* Create new commit in the repository from a list of `git_object` pointers
*
* The message will **not** be cleaned up automatically. You can do that
* with the `git_message_prettify()` function.
*
* @param id Pointer in which to store the OID of the newly created commit
*
* @param repo Repository where to store the commit
*
* @param update_ref If not NULL, name of the reference that
*	will be updated to point to this commit. If the reference
*	is not direct, it will be resolved to a direct reference.
*	Use "HEAD" to update the HEAD of the current branch and
*	make it point to this commit. If the reference doesn't
*	exist yet, it will be created. If it does exist, the first
*	parent must be the tip of this branch.
*
* @param author Signature with author and author time of commit
*
* @param committer Signature with committer and * commit time of commit
*
* @param message_encoding The encoding for the message in the
*  commit, represented with a standard encoding name.
*  E.g. "UTF-8". If NULL, no encoding header is written and
*  UTF-8 is assumed.
*
* @param message Full message for this commit
*
* @param tree An instance of a `git_tree` object that will
*  be used as the tree for the commit. This tree object must
*  also be owned by the given `repo`.
*
* @param parent_count Number of parents for this commit
*
* @param parents Array of `parent_count` pointers to `git_commit`
*  objects that will be used as the parents for this commit. This
*  array may be NULL if `parent_count` is 0 (root commit). All the
*  given commits must be owned by the `repo`.
*
* @return 0 or an error code
*	The created commit will be written to the Object Database and
*	the given reference will be updated to point to it
*/
git_commit_create :: (id: *git_oid, repo: *git_repository, update_ref: *u8, author: *git_signature, committer: *git_signature, message_encoding: *u8, message: *u8, tree: *git_tree, parent_count: u64, parents: **git_commit) -> s32 #foreign libgit2;

/**
* Create new commit in the repository using a variable argument list.
*
* The message will **not** be cleaned up automatically. You can do that
* with the `git_message_prettify()` function.
*
* The parents for the commit are specified as a variable list of pointers
* to `const git_commit *`. Note that this is a convenience method which may
* not be safe to export for certain languages or compilers
*
* All other parameters remain the same as `git_commit_create()`.
*
* @param id Pointer in which to store the OID of the newly created commit
*
* @param repo Repository where to store the commit
*
* @param update_ref If not NULL, name of the reference that
*	will be updated to point to this commit. If the reference
*	is not direct, it will be resolved to a direct reference.
*	Use "HEAD" to update the HEAD of the current branch and
*	make it point to this commit. If the reference doesn't
*	exist yet, it will be created. If it does exist, the first
*	parent must be the tip of this branch.
*
* @param author Signature with author and author time of commit
*
* @param committer Signature with committer and * commit time of commit
*
* @param message_encoding The encoding for the message in the
*  commit, represented with a standard encoding name.
*  E.g. "UTF-8". If NULL, no encoding header is written and
*  UTF-8 is assumed.
*
* @param message Full message for this commit
*
* @param tree An instance of a `git_tree` object that will
*  be used as the tree for the commit. This tree object must
*  also be owned by the given `repo`.
*
* @param parent_count Number of parents for this commit
*
* @return 0 or an error code
*	The created commit will be written to the Object Database and
*	the given reference will be updated to point to it
*/
git_commit_create_v :: (id: *git_oid, repo: *git_repository, update_ref: *u8, author: *git_signature, committer: *git_signature, message_encoding: *u8, message: *u8, tree: *git_tree, parent_count: u64, __args: ..Any) -> s32 #foreign libgit2;

git_commit_create_options :: struct {
    version:            u32;

    /**
    * Flags for creating the commit.
    *
    * If `allow_empty_commit` is specified, a commit with no changes
    * from the prior commit (and "empty" commit) is allowed. Otherwise,
    * commit creation will be stopped.
    */
    allow_empty_commit: u32; /* 1 bits */

    /** The commit author, or NULL for the default. */
    author:             *git_signature;

    /** The committer, or NULL for the default. */
    committer:          *git_signature;

    /** Encoding for the commit message; leave NULL for default. */
    message_encoding:   *u8;
}

/**
* Commits the staged changes in the repository; this is a near analog to
* `git commit -m message`.
*
* By default, empty commits are not allowed.
*
* @param id pointer to store the new commit's object id
* @param repo repository to commit changes in
* @param message the commit message
* @param opts options for creating the commit
* @return 0 on success, GIT_EUNCHANGED if there were no changes to commit, or an error code
*/
git_commit_create_from_stage :: (id: *git_oid, repo: *git_repository, message: *u8, opts: *git_commit_create_options) -> s32 #foreign libgit2;

/**
* Amend an existing commit by replacing only non-NULL values.
*
* This creates a new commit that is exactly the same as the old commit,
* except that any non-NULL values will be updated.  The new commit has
* the same parents as the old commit.
*
* The `update_ref` value works as in the regular `git_commit_create()`,
* updating the ref to point to the newly rewritten commit.  If you want
* to amend a commit that is not currently the tip of the branch and then
* rewrite the following commits to reach a ref, pass this as NULL and
* update the rest of the commit chain and ref separately.
*
* Unlike `git_commit_create()`, the `author`, `committer`, `message`,
* `message_encoding`, and `tree` parameters can be NULL in which case this
* will use the values from the original `commit_to_amend`.
*
* All parameters have the same meanings as in `git_commit_create()`.
*
* @param id Pointer in which to store the OID of the newly created commit
*
* @param commit_to_amend The commit to amend
*
* @param update_ref If not NULL, name of the reference that
*	will be updated to point to this commit. If the reference
*	is not direct, it will be resolved to a direct reference.
*	Use "HEAD" to update the HEAD of the current branch and
*	make it point to this commit. If the reference doesn't
*	exist yet, it will be created. If it does exist, the first
*	parent must be the tip of this branch.
*
* @param author Signature with author and author time of commit
*
* @param committer Signature with committer and * commit time of commit
*
* @param message_encoding The encoding for the message in the
*  commit, represented with a standard encoding name.
*  E.g. "UTF-8". If NULL, no encoding header is written and
*  UTF-8 is assumed.
*
* @param message Full message for this commit
*
* @param tree An instance of a `git_tree` object that will
*  be used as the tree for the commit. This tree object must
*  also be owned by the given `repo`.
*
* @return 0 or an error code
*	The created commit will be written to the Object Database and
*	the given reference will be updated to point to it
*/
git_commit_amend :: (id: *git_oid, commit_to_amend: *git_commit, update_ref: *u8, author: *git_signature, committer: *git_signature, message_encoding: *u8, message: *u8, tree: *git_tree) -> s32 #foreign libgit2;

/**
* Create a commit and write it into a buffer
*
* Create a commit as with `git_commit_create()` but instead of
* writing it to the objectdb, write the contents of the object into a
* buffer.
*
* @param out the buffer into which to write the commit object content
*
* @param repo Repository where the referenced tree and parents live
*
* @param author Signature with author and author time of commit
*
* @param committer Signature with committer and * commit time of commit
*
* @param message_encoding The encoding for the message in the
*  commit, represented with a standard encoding name.
*  E.g. "UTF-8". If NULL, no encoding header is written and
*  UTF-8 is assumed.
*
* @param message Full message for this commit
*
* @param tree An instance of a `git_tree` object that will
*  be used as the tree for the commit. This tree object must
*  also be owned by the given `repo`.
*
* @param parent_count Number of parents for this commit
*
* @param parents Array of `parent_count` pointers to `git_commit`
*  objects that will be used as the parents for this commit. This
*  array may be NULL if `parent_count` is 0 (root commit). All the
*  given commits must be owned by the `repo`.
*
* @return 0 or an error code
*/
git_commit_create_buffer :: (out: *git_buf, repo: *git_repository, author: *git_signature, committer: *git_signature, message_encoding: *u8, message: *u8, tree: *git_tree, parent_count: u64, parents: **git_commit) -> s32 #foreign libgit2;

/**
* Create a commit object from the given buffer and signature
*
* Given the unsigned commit object's contents, its signature and the
* header field in which to store the signature, attach the signature
* to the commit and write it into the given repository.
*
* @param out the resulting commit id
* @param repo the repository to create the commit in.
* @param commit_content the content of the unsigned commit object
* @param signature the signature to add to the commit. Leave `NULL`
* to create a commit without adding a signature field.
* @param signature_field which header field should contain this
* signature. Leave `NULL` for the default of "gpgsig"
* @return 0 or an error code
*/
git_commit_create_with_signature :: (out: *git_oid, repo: *git_repository, commit_content: *u8, signature: *u8, signature_field: *u8) -> s32 #foreign libgit2;

/**
* Create an in-memory copy of a commit. The copy must be explicitly
* free'd or it will leak.
*
* @param out Pointer to store the copy of the commit
* @param source Original commit to copy
* @return 0
*/
git_commit_dup :: (out: **git_commit, source: *git_commit) -> s32 #foreign libgit2;

/**
* Commit creation callback: used when a function is going to create
* commits (for example, in `git_rebase_commit`) to allow callers to
* override the commit creation behavior.  For example, users may
* wish to sign commits by providing this information to
* `git_commit_create_buffer`, signing that buffer, then calling
* `git_commit_create_with_signature`.  The resultant commit id
* should be set in the `out` object id parameter.
*
* @param out pointer that this callback will populate with the object
*            id of the commit that is created
* @param author the author name and time of the commit
* @param committer the committer name and time of the commit
* @param message_encoding the encoding of the given message, or NULL
*                         to assume UTF8
* @param message the commit message
* @param tree the tree to be committed
* @param parent_count the number of parents for this commit
* @param parents the commit parents
* @param payload the payload pointer in the rebase options
* @return 0 if this callback has created the commit and populated the out
*         parameter, GIT_PASSTHROUGH if the callback has not created a
*         commit and wants the calling function to create the commit as
*         if no callback had been specified, any other value to stop
*         and return a failure
*/
git_commit_create_cb :: #type (out: *git_oid, author: *git_signature, committer: *git_signature, message_encoding: *u8, message: *u8, tree: *git_tree, parent_count: u64, parents: **git_commit, payload: *void) -> s32 #c_call;

/** An array of commits returned from the library */
git_commitarray :: struct {
    commits: **git_commit;
    count:   u64;
}

/**
* Free the commits contained in a commit array.  This method should
* be called on `git_commitarray` objects that were provided by the
* library.  Not doing so will result in a memory leak.
*
* This does not free the `git_commitarray` itself, since the library
* will never allocate that object directly itself.
*
* @param array The git_commitarray that contains commits to free
*/
git_commitarray_dispose :: (array: *git_commitarray) -> void #foreign libgit2;

/**
* Open a git repository.
*
* The 'path' argument must point to either a git repository
* folder, or an existing work dir.
*
* The method will automatically detect if 'path' is a normal
* or bare repository or fail is 'path' is neither.
*
* Note that the libgit2 library _must_ be initialized using
* `git_libgit2_init` before any APIs can be called, including
* this one.
*
* @param[out] out pointer to the repo which will be opened
* @param path the path to the repository
* @return 0 or an error code
*/
git_repository_open :: (out: **git_repository, path: *u8) -> s32 #foreign libgit2;

/**
* Open working tree as a repository
*
* Open the working directory of the working tree as a normal
* repository that can then be worked on.
*
* @param out Output pointer containing opened repository
* @param wt Working tree to open
* @return 0 or an error code
*/
git_repository_open_from_worktree :: (out: **git_repository, wt: *git_worktree) -> s32 #foreign libgit2;

/**
* Create a "fake" repository to wrap an object database
*
* Create a repository object to wrap an object database to be used
* with the API when all you have is an object database. This doesn't
* have any paths associated with it, so use with care.
*
* @param out pointer to the repo
* @param odb the object database to wrap
* @return 0 or an error code
*/
git_repository_wrap_odb :: (out: **git_repository, odb: *git_odb) -> s32 #foreign libgit2;

/**
* Look for a git repository and copy its path in the given buffer.
* The lookup start from base_path and walk across parent directories
* if nothing has been found. The lookup ends when the first repository
* is found, or when reaching a directory referenced in ceiling_dirs
* or when the filesystem changes (in case across_fs is true).
*
* The method will automatically detect if the repository is bare
* (if there is a repository).
*
* Note that the libgit2 library _must_ be initialized using
* `git_libgit2_init` before any APIs can be called, including
* this one.
*
* @param out A pointer to a user-allocated git_buf which will contain
* the found path.
*
* @param start_path The base path where the lookup starts.
*
* @param across_fs If true, then the lookup will not stop when a
* filesystem device change is detected while exploring parent directories.
*
* @param ceiling_dirs A GIT_PATH_LIST_SEPARATOR separated list of
* absolute symbolic link free paths. The lookup will stop when any
* of this paths is reached. Note that the lookup always performs on
* start_path no matter start_path appears in ceiling_dirs ceiling_dirs
* might be NULL (which is equivalent to an empty string)
*
* @return 0 or an error code
*/
git_repository_discover :: (out: *git_buf, start_path: *u8, across_fs: s32, ceiling_dirs: *u8) -> s32 #foreign libgit2;

/**
* Option flags for `git_repository_open_ext`.
*/
git_repository_open_flag_t :: enum s32 {
    NO_SEARCH :: 1;

    CROSS_FS  :: 2;

    BARE      :: 4;

    NO_DOTGIT :: 8;

    FROM_ENV  :: 16;
}

/**
* Find and open a repository with extended controls.
*
* Note that the libgit2 library _must_ be initialized using
* `git_libgit2_init` before any APIs can be called, including
* this one.
*
* @param[out] out Pointer to the repo which will be opened.  This can
*        actually be NULL if you only want to use the error code to
*        see if a repo at this path could be opened.
* @param path Path to open as git repository.  If the flags
*        permit "searching", then this can be a path to a subdirectory
*        inside the working directory of the repository. May be NULL if
*        flags is GIT_REPOSITORY_OPEN_FROM_ENV.
* @param flags A combination of the GIT_REPOSITORY_OPEN flags above.
* @param ceiling_dirs A GIT_PATH_LIST_SEPARATOR delimited list of path
*        prefixes at which the search for a containing repository should
*        terminate.
* @return 0 on success, GIT_ENOTFOUND if no repository could be found,
*        or -1 if there was a repository but open failed for some reason
*        (such as repo corruption or system errors).
*/
git_repository_open_ext :: (out: **git_repository, path: *u8, flags: u32, ceiling_dirs: *u8) -> s32 #foreign libgit2;

/**
* Open a bare repository on the serverside.
*
* This is a fast open for bare repositories that will come in handy
* if you're e.g. hosting git repositories and need to access them
* efficiently
*
* Note that the libgit2 library _must_ be initialized using
* `git_libgit2_init` before any APIs can be called, including
* this one.
*
* @param[out] out Pointer to the repo which will be opened.
* @param bare_path Direct path to the bare repository
* @return 0 on success, or an error code
*/
git_repository_open_bare :: (out: **git_repository, bare_path: *u8) -> s32 #foreign libgit2;

/**
* Free a previously allocated repository
*
* Note that after a repository is free'd, all the objects it has spawned
* will still exist until they are manually closed by the user
* with `git_object_free`, but accessing any of the attributes of
* an object without a backing repository will result in undefined
* behavior
*
* @param repo repository handle to close. If NULL nothing occurs.
*/
git_repository_free :: (repo: *git_repository) -> void #foreign libgit2;

/**
* Creates a new Git repository in the given folder.
*
* TODO:
*	- Reinit the repository
*
* Note that the libgit2 library _must_ be initialized using
* `git_libgit2_init` before any APIs can be called, including
* this one.
*
* @param[out] out pointer to the repo which will be created or reinitialized
* @param path the path to the repository
* @param is_bare if true, a Git repository without a working directory is
*		created at the pointed path. If false, provided path will be
*		considered as the working directory into which the .git directory
*		will be created.
*
* @return 0 or an error code
*/
git_repository_init :: (out: **git_repository, path: *u8, is_bare: u32) -> s32 #foreign libgit2;

/**
* Option flags for `git_repository_init_ext`.
*
* These flags configure extra behaviors to `git_repository_init_ext`.
* In every case, the default behavior is the zero value (i.e. flag is
* not set). Just OR the flag values together for the `flags` parameter
* when initializing a new repo.
*/
git_repository_init_flag_t :: enum s32 {
    BARE              :: 1;

    NO_REINIT         :: 2;

    NO_DOTGIT_DIR     :: 4;

    MKDIR             :: 8;

    MKPATH            :: 16;

    EXTERNAL_TEMPLATE :: 32;

    RELATIVE_GITLINK  :: 64;
}

/**
* Mode options for `git_repository_init_ext`.
*
* Set the mode field of the `git_repository_init_options` structure
* either to the custom mode that you would like, or to one of the
* defined modes.
*/
git_repository_init_mode_t :: enum s32 {
    UMASK :: 0;

    GROUP :: 1533;

    ALL   :: 1535;
}

/**
* Extended options structure for `git_repository_init_ext`.
*
* This contains extra options for `git_repository_init_ext` that enable
* additional initialization features.
*/
git_repository_init_options :: struct {
    version:       u32;

    /**
    * Combination of GIT_REPOSITORY_INIT flags above.
    */
    flags:         u32;

    /**
    * Set to one of the standard GIT_REPOSITORY_INIT_SHARED_... constants
    * above, or to a custom value that you would like.
    */
    mode:          u32;

    /**
    * The path to the working dir or NULL for default (i.e. repo_path parent
    * on non-bare repos). IF THIS IS RELATIVE PATH, IT WILL BE EVALUATED
    * RELATIVE TO THE REPO_PATH. If this is not the "natural" working
    * directory, a .git gitlink file will be created here linking to the
    * repo_path.
    */
    workdir_path:  *u8;

    /**
    * If set, this will be used to initialize the "description" file in the
    * repository, instead of using the template content.
    */
    description:   *u8;

    /**
    * When GIT_REPOSITORY_INIT_EXTERNAL_TEMPLATE is set, this contains
    * the path to use for the template directory. If this is NULL, the config
    * or default directory options will be used instead.
    */
    template_path: *u8;

    /**
    * The name of the head to point HEAD at. If NULL, then this will be
    * treated as "master" and the HEAD ref will be set to "refs/heads/master".
    * If this begins with "refs/" it will be used verbatim;
    * otherwise "refs/heads/" will be prefixed.
    */
    initial_head:  *u8;

    /**
    * If this is non-NULL, then after the rest of the repository
    * initialization is completed, an "origin" remote will be added
    * pointing to this URL.
    */
    origin_url:    *u8;
}

/**
* Initialize git_repository_init_options structure
*
* Initializes a `git_repository_init_options` with default values. Equivalent to
* creating an instance with `GIT_REPOSITORY_INIT_OPTIONS_INIT`.
*
* @param opts The `git_repository_init_options` struct to initialize.
* @param version The struct version; pass `GIT_REPOSITORY_INIT_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_repository_init_options_init :: (opts: *git_repository_init_options, version: u32) -> s32 #foreign libgit2;

/**
* Create a new Git repository in the given folder with extended controls.
*
* This will initialize a new git repository (creating the repo_path
* if requested by flags) and working directory as needed.  It will
* auto-detect the case sensitivity of the file system and if the
* file system supports file mode bits correctly.
*
* Note that the libgit2 library _must_ be initialized using
* `git_libgit2_init` before any APIs can be called, including
* this one.
*
* @param out Pointer to the repo which will be created or reinitialized.
* @param repo_path The path to the repository.
* @param opts Pointer to git_repository_init_options struct.
* @return 0 or an error code on failure.
*/
git_repository_init_ext :: (out: **git_repository, repo_path: *u8, opts: *git_repository_init_options) -> s32 #foreign libgit2;

/**
* Retrieve and resolve the reference pointed at by HEAD.
*
* The returned `git_reference` will be owned by caller and
* `git_reference_free()` must be called when done with it to release the
* allocated memory and prevent a leak.
*
* @param[out] out pointer to the reference which will be retrieved
* @param repo a repository object
*
* @return 0 on success, GIT_EUNBORNBRANCH when HEAD points to a non existing
* branch, GIT_ENOTFOUND when HEAD is missing; an error code otherwise
*/
git_repository_head :: (out: **git_reference, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Retrieve the referenced HEAD for the worktree
*
* @param out pointer to the reference which will be retrieved
* @param repo a repository object
* @param name name of the worktree to retrieve HEAD for
* @return 0 when successful, error-code otherwise
*/
git_repository_head_for_worktree :: (out: **git_reference, repo: *git_repository, name: *u8) -> s32 #foreign libgit2;

/**
* Check if a repository's HEAD is detached
*
* A repository's HEAD is detached when it points directly to a commit
* instead of a branch.
*
* @param repo Repo to test
* @return 1 if HEAD is detached, 0 if it's not; error code if there
* was an error.
*/
git_repository_head_detached :: (repo: *git_repository) -> s32 #foreign libgit2;

/**
* Check if a worktree's HEAD is detached
*
* A worktree's HEAD is detached when it points directly to a
* commit instead of a branch.
*
* @param repo a repository object
* @param name name of the worktree to retrieve HEAD for
* @return 1 if HEAD is detached, 0 if its not; error code if
*  there was an error
*/
git_repository_head_detached_for_worktree :: (repo: *git_repository, name: *u8) -> s32 #foreign libgit2;

/**
* Check if the current branch is unborn
*
* An unborn branch is one named from HEAD but which doesn't exist in
* the refs namespace, because it doesn't have any commit to point to.
*
* @param repo Repo to test
* @return 1 if the current branch is unborn, 0 if it's not; error
* code if there was an error
*/
git_repository_head_unborn :: (repo: *git_repository) -> s32 #foreign libgit2;

/**
* Check if a repository is empty
*
* An empty repository has just been initialized and contains no references
* apart from HEAD, which must be pointing to the unborn master branch,
* or the branch specified for the repository in the `init.defaultBranch`
* configuration variable.
*
* @param repo Repo to test
* @return 1 if the repository is empty, 0 if it isn't, error code
* if the repository is corrupted
*/
git_repository_is_empty :: (repo: *git_repository) -> s32 #foreign libgit2;

/**
* List of items which belong to the git repository layout
*/
git_repository_item_t :: enum s32 {
    GITDIR          :: 0;
    WORKDIR         :: 1;
    COMMONDIR       :: 2;
    INDEX           :: 3;
    OBJECTS         :: 4;
    REFS            :: 5;
    PACKED_REFS     :: 6;
    REMOTES         :: 7;
    CONFIG          :: 8;
    INFO            :: 9;
    HOOKS           :: 10;
    LOGS            :: 11;
    MODULES         :: 12;
    WORKTREES       :: 13;
    WORKTREE_CONFIG :: 14;
    LAST            :: 15;
}

/**
* Get the location of a specific repository file or directory
*
* This function will retrieve the path of a specific repository
* item. It will thereby honor things like the repository's
* common directory, gitdir, etc. In case a file path cannot
* exist for a given item (e.g. the working directory of a bare
* repository), GIT_ENOTFOUND is returned.
*
* @param out Buffer to store the path at
* @param repo Repository to get path for
* @param item The repository item for which to retrieve the path
* @return 0, GIT_ENOTFOUND if the path cannot exist or an error code
*/
git_repository_item_path :: (out: *git_buf, repo: *git_repository, item: git_repository_item_t) -> s32 #foreign libgit2;

/**
* Get the path of this repository
*
* This is the path of the `.git` folder for normal repositories,
* or of the repository itself for bare repositories.
*
* @param repo A repository object
* @return the path to the repository
*/
git_repository_path :: (repo: *git_repository) -> *u8 #foreign libgit2;

/**
* Get the path of the working directory for this repository
*
* If the repository is bare, this function will always return
* NULL.
*
* @param repo A repository object
* @return the path to the working dir, if it exists
*/
git_repository_workdir :: (repo: *git_repository) -> *u8 #foreign libgit2;

/**
* Get the path of the shared common directory for this repository.
*
* If the repository is bare, it is the root directory for the repository.
* If the repository is a worktree, it is the parent repo's gitdir.
* Otherwise, it is the gitdir.
*
* @param repo A repository object
* @return the path to the common dir
*/
git_repository_commondir :: (repo: *git_repository) -> *u8 #foreign libgit2;

/**
* Set the path to the working directory for this repository
*
* The working directory doesn't need to be the same one
* that contains the `.git` folder for this repository.
*
* If this repository is bare, setting its working directory
* will turn it into a normal repository, capable of performing
* all the common workdir operations (checkout, status, index
* manipulation, etc).
*
* @param repo A repository object
* @param workdir The path to a working directory
* @param update_gitlink Create/update gitlink in workdir and set config
*        "core.worktree" (if workdir is not the parent of the .git directory)
* @return 0, or an error code
*/
git_repository_set_workdir :: (repo: *git_repository, workdir: *u8, update_gitlink: s32) -> s32 #foreign libgit2;

/**
* Check if a repository is bare
*
* @param repo Repo to test
* @return 1 if the repository is bare, 0 otherwise.
*/
git_repository_is_bare :: (repo: *git_repository) -> s32 #foreign libgit2;

/**
* Check if a repository is a linked work tree
*
* @param repo Repo to test
* @return 1 if the repository is a linked work tree, 0 otherwise.
*/
git_repository_is_worktree :: (repo: *git_repository) -> s32 #foreign libgit2;

/**
* Get the configuration file for this repository.
*
* If a configuration file has not been set, the default
* config set for the repository will be returned, including
* global and system configurations (if they are available).
*
* The configuration file must be freed once it's no longer
* being used by the user.
*
* @param out Pointer to store the loaded configuration
* @param repo A repository object
* @return 0, or an error code
*/
git_repository_config :: (out: **git_config, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Get a snapshot of the repository's configuration
*
* Convenience function to take a snapshot from the repository's
* configuration.  The contents of this snapshot will not change,
* even if the underlying config files are modified.
*
* The configuration file must be freed once it's no longer
* being used by the user.
*
* @param out Pointer to store the loaded configuration
* @param repo the repository
* @return 0, or an error code
*/
git_repository_config_snapshot :: (out: **git_config, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Get the Object Database for this repository.
*
* If a custom ODB has not been set, the default
* database for the repository will be returned (the one
* located in `.git/objects`).
*
* The ODB must be freed once it's no longer being used by
* the user.
*
* @param[out] out Pointer to store the loaded ODB
* @param repo A repository object
* @return 0, or an error code
*/
git_repository_odb :: (out: **git_odb, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Get the Reference Database Backend for this repository.
*
* If a custom refsdb has not been set, the default database for
* the repository will be returned (the one that manipulates loose
* and packed references in the `.git` directory).
*
* The refdb must be freed once it's no longer being used by
* the user.
*
* @param[out] out Pointer to store the loaded refdb
* @param repo A repository object
* @return 0, or an error code
*/
git_repository_refdb :: (out: **git_refdb, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Get the Index file for this repository.
*
* If a custom index has not been set, the default
* index for the repository will be returned (the one
* located in `.git/index`).
*
* The index must be freed once it's no longer being used by
* the user.
*
* @param[out] out Pointer to store the loaded index
* @param repo A repository object
* @return 0, or an error code
*/
git_repository_index :: (out: **git_index, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Retrieve git's prepared message
*
* Operations such as git revert/cherry-pick/merge with the -n option
* stop just short of creating a commit with the changes and save
* their prepared message in .git/MERGE_MSG so the next git-commit
* execution can present it to the user for them to amend if they
* wish.
*
* Use this function to get the contents of this file. Don't forget to
* remove the file after you create the commit.
*
* @param out git_buf to write data into
* @param repo Repository to read prepared message from
* @return 0, GIT_ENOTFOUND if no message exists or an error code
*/
git_repository_message :: (out: *git_buf, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Remove git's prepared message.
*
* Remove the message that `git_repository_message` retrieves.
*
* @param repo Repository to remove prepared message from.
* @return 0 or an error code.
*/
git_repository_message_remove :: (repo: *git_repository) -> s32 #foreign libgit2;

/**
* Remove all the metadata associated with an ongoing command like merge,
* revert, cherry-pick, etc.  For example: MERGE_HEAD, MERGE_MSG, etc.
*
* @param repo A repository object
* @return 0 on success, or error
*/
git_repository_state_cleanup :: (repo: *git_repository) -> s32 #foreign libgit2;

/**
* Callback used to iterate over each FETCH_HEAD entry
*
* @see git_repository_fetchhead_foreach
*
* @param ref_name The reference name
* @param remote_url The remote URL
* @param oid The reference target OID
* @param is_merge Was the reference the result of a merge
* @param payload Payload passed to git_repository_fetchhead_foreach
* @return non-zero to terminate the iteration
*/
git_repository_fetchhead_foreach_cb :: #type (ref_name: *u8, remote_url: *u8, oid: *git_oid, is_merge: u32, payload: *void) -> s32 #c_call;

/**
* Invoke 'callback' for each entry in the given FETCH_HEAD file.
*
* Return a non-zero value from the callback to stop the loop.
*
* @param repo A repository object
* @param callback Callback function
* @param payload Pointer to callback data (optional)
* @return 0 on success, non-zero callback return value, GIT_ENOTFOUND if
*         there is no FETCH_HEAD file, or other error code.
*/
git_repository_fetchhead_foreach :: (repo: *git_repository, callback: git_repository_fetchhead_foreach_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Callback used to iterate over each MERGE_HEAD entry
*
* @see git_repository_mergehead_foreach
*
* @param oid The merge OID
* @param payload Payload passed to git_repository_mergehead_foreach
* @return non-zero to terminate the iteration
*/
git_repository_mergehead_foreach_cb :: #type (oid: *git_oid, payload: *void) -> s32 #c_call;

/**
* If a merge is in progress, invoke 'callback' for each commit ID in the
* MERGE_HEAD file.
*
* Return a non-zero value from the callback to stop the loop.
*
* @param repo A repository object
* @param callback Callback function
* @param payload Pointer to callback data (optional)
* @return 0 on success, non-zero callback return value, GIT_ENOTFOUND if
*         there is no MERGE_HEAD file, or other error code.
*/
git_repository_mergehead_foreach :: (repo: *git_repository, callback: git_repository_mergehead_foreach_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Calculate hash of file using repository filtering rules.
*
* If you simply want to calculate the hash of a file on disk with no filters,
* you can just use the `git_odb_hashfile()` API.  However, if you want to
* hash a file in the repository and you want to apply filtering rules (e.g.
* crlf filters) before generating the SHA, then use this function.
*
* Note: if the repository has `core.safecrlf` set to fail and the
* filtering triggers that failure, then this function will return an
* error and not calculate the hash of the file.
*
* @param out Output value of calculated SHA
* @param repo Repository pointer
* @param path Path to file on disk whose contents should be hashed.  This
*             may be an absolute path or a relative path, in which case it
*             will be treated as a path within the working directory.
* @param type The object type to hash as (e.g. GIT_OBJECT_BLOB)
* @param as_path The path to use to look up filtering rules. If this is
*             an empty string then no filters will be applied when
*             calculating the hash. If this is `NULL` and the `path`
*             parameter is a file within the repository's working
*             directory, then the `path` will be used.
* @return 0 on success, or an error code
*/
git_repository_hashfile :: (out: *git_oid, repo: *git_repository, path: *u8, type: git_object_t, as_path: *u8) -> s32 #foreign libgit2;

/**
* Make the repository HEAD point to the specified reference.
*
* If the provided reference points to a Tree or a Blob, the HEAD is
* unaltered and -1 is returned.
*
* If the provided reference points to a branch, the HEAD will point
* to that branch, staying attached, or become attached if it isn't yet.
* If the branch doesn't exist yet, no error will be return. The HEAD
* will then be attached to an unborn branch.
*
* Otherwise, the HEAD will be detached and will directly point to
* the Commit.
*
* @param repo Repository pointer
* @param refname Canonical name of the reference the HEAD should point at
* @return 0 on success, or an error code
*/
git_repository_set_head :: (repo: *git_repository, refname: *u8) -> s32 #foreign libgit2;

/**
* Make the repository HEAD directly point to the Commit.
*
* If the provided committish cannot be found in the repository, the HEAD
* is unaltered and GIT_ENOTFOUND is returned.
*
* If the provided committish cannot be peeled into a commit, the HEAD
* is unaltered and -1 is returned.
*
* Otherwise, the HEAD will eventually be detached and will directly point to
* the peeled Commit.
*
* @param repo Repository pointer
* @param committish Object id of the Commit the HEAD should point to
* @return 0 on success, or an error code
*/
git_repository_set_head_detached :: (repo: *git_repository, committish: *git_oid) -> s32 #foreign libgit2;

/**
* Make the repository HEAD directly point to the Commit.
*
* This behaves like `git_repository_set_head_detached()` but takes an
* annotated commit, which lets you specify which extended sha syntax
* string was specified by a user, allowing for more exact reflog
* messages.
*
* See the documentation for `git_repository_set_head_detached()`.
*
* @param repo Repository pointer
* @param committish annotated commit to point HEAD to
* @return 0 on success, or an error code
*/
git_repository_set_head_detached_from_annotated :: (repo: *git_repository, committish: *git_annotated_commit) -> s32 #foreign libgit2;

/**
* Detach the HEAD.
*
* If the HEAD is already detached and points to a Commit, 0 is returned.
*
* If the HEAD is already detached and points to a Tag, the HEAD is
* updated into making it point to the peeled Commit, and 0 is returned.
*
* If the HEAD is already detached and points to a non committish, the HEAD is
* unaltered, and -1 is returned.
*
* Otherwise, the HEAD will be detached and point to the peeled Commit.
*
* @param repo Repository pointer
* @return 0 on success, GIT_EUNBORNBRANCH when HEAD points to a non existing
* branch or an error code
*/
git_repository_detach_head :: (repo: *git_repository) -> s32 #foreign libgit2;

/**
* Repository state
*
* These values represent possible states for the repository to be in,
* based on the current operation which is ongoing.
*/
git_repository_state_t :: enum s32 {
    NONE                    :: 0;
    MERGE                   :: 1;
    REVERT                  :: 2;
    REVERT_SEQUENCE         :: 3;
    CHERRYPICK              :: 4;
    CHERRYPICK_SEQUENCE     :: 5;
    BISECT                  :: 6;
    REBASE                  :: 7;
    REBASE_INTERACTIVE      :: 8;
    REBASE_MERGE            :: 9;
    APPLY_MAILBOX           :: 10;
    APPLY_MAILBOX_OR_REBASE :: 11;
}

/**
* Determines the status of a git repository - ie, whether an operation
* (merge, cherry-pick, etc) is in progress.
*
* @param repo Repository pointer
* @return The state of the repository
*/
git_repository_state :: (repo: *git_repository) -> s32 #foreign libgit2;

/**
* Sets the active namespace for this Git Repository
*
* This namespace affects all reference operations for the repo.
* See `man gitnamespaces`
*
* @param repo The repo
* @param nmspace The namespace. This should not include the refs
*	folder, e.g. to namespace all references under `refs/namespaces/foo/`,
*	use `foo` as the namespace.
*	@return 0 on success, -1 on error
*/
git_repository_set_namespace :: (repo: *git_repository, nmspace: *u8) -> s32 #foreign libgit2;

/**
* Get the currently active namespace for this repository
*
* @param repo The repo
* @return the active namespace, or NULL if there isn't one
*/
git_repository_get_namespace :: (repo: *git_repository) -> *u8 #foreign libgit2;

/**
* Determine if the repository was a shallow clone
*
* @param repo The repository
* @return 1 if shallow, zero if not
*/
git_repository_is_shallow :: (repo: *git_repository) -> s32 #foreign libgit2;

/**
* Retrieve the configured identity to use for reflogs
*
* The memory is owned by the repository and must not be freed by the
* user.
*
* @param[out] name where to store the pointer to the name
* @param[out] email where to store the pointer to the email
* @param repo the repository
* @return 0 or an error code
*/
git_repository_ident :: (name: **u8, email: **u8, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Set the identity to be used for writing reflogs
*
* If both are set, this name and email will be used to write to the
* reflog. Pass NULL to unset. When unset, the identity will be taken
* from the repository's configuration.
*
* @param repo the repository to configure
* @param name the name to use for the reflog entries
* @param email the email to use for the reflog entries
* @return 0 or an error code.
*/
git_repository_set_ident :: (repo: *git_repository, name: *u8, email: *u8) -> s32 #foreign libgit2;

/**
* Gets the object type used by this repository.
*
* @param repo the repository
* @return the object id type
*/
git_repository_oid_type :: (repo: *git_repository) -> git_oid_t #foreign libgit2;

/**
* Gets the parents of the next commit, given the current repository state.
* Generally, this is the HEAD commit, except when performing a merge, in
* which case it is two or more commits.
*
* @param commits a `git_commitarray` that will contain the commit parents
* @param repo the repository
* @return 0 or an error code
*/
git_repository_commit_parents :: (commits: *git_commitarray, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Creates a `git_annotated_commit` from the given reference.
* The resulting git_annotated_commit must be freed with
* `git_annotated_commit_free`.
*
* @param[out] out pointer to store the git_annotated_commit result in
* @param repo repository that contains the given reference
* @param ref reference to use to lookup the git_annotated_commit
* @return 0 on success or error code
*/
git_annotated_commit_from_ref :: (out: **git_annotated_commit, repo: *git_repository, ref: *git_reference) -> s32 #foreign libgit2;

/**
* Creates a `git_annotated_commit` from the given fetch head data.
* The resulting git_annotated_commit must be freed with
* `git_annotated_commit_free`.
*
* @param[out] out pointer to store the git_annotated_commit result in
* @param repo repository that contains the given commit
* @param branch_name name of the (remote) branch
* @param remote_url url of the remote
* @param id the commit object id of the remote branch
* @return 0 on success or error code
*/
git_annotated_commit_from_fetchhead :: (out: **git_annotated_commit, repo: *git_repository, branch_name: *u8, remote_url: *u8, id: *git_oid) -> s32 #foreign libgit2;

/**
* Creates a `git_annotated_commit` from the given commit id.
* The resulting git_annotated_commit must be freed with
* `git_annotated_commit_free`.
*
* An annotated commit contains information about how it was
* looked up, which may be useful for functions like merge or
* rebase to provide context to the operation.  For example,
* conflict files will include the name of the source or target
* branches being merged.  It is therefore preferable to use the
* most specific function (eg `git_annotated_commit_from_ref`)
* instead of this one when that data is known.
*
* @param[out] out pointer to store the git_annotated_commit result in
* @param repo repository that contains the given commit
* @param id the commit object id to lookup
* @return 0 on success or error code
*/
git_annotated_commit_lookup :: (out: **git_annotated_commit, repo: *git_repository, id: *git_oid) -> s32 #foreign libgit2;

/**
* Creates a `git_annotated_commit` from a revision string.
*
* See `man gitrevisions`, or
* http://git-scm.com/docs/git-rev-parse.html#_specifying_revisions for
* information on the syntax accepted.
*
* @param[out] out pointer to store the git_annotated_commit result in
* @param repo repository that contains the given commit
* @param revspec the extended sha syntax string to use to lookup the commit
* @return 0 on success or error code
*/
git_annotated_commit_from_revspec :: (out: **git_annotated_commit, repo: *git_repository, revspec: *u8) -> s32 #foreign libgit2;

/**
* Gets the commit ID that the given `git_annotated_commit` refers to.
*
* @param commit the given annotated commit
* @return commit id
*/
git_annotated_commit_id :: (commit: *git_annotated_commit) -> *git_oid #foreign libgit2;

/**
* Get the refname that the given `git_annotated_commit` refers to.
*
* @param commit the given annotated commit
* @return ref name.
*/
git_annotated_commit_ref :: (commit: *git_annotated_commit) -> *u8 #foreign libgit2;

/**
* Frees a `git_annotated_commit`.
*
* @param commit annotated commit to free
*/
git_annotated_commit_free :: (commit: *git_annotated_commit) -> void #foreign libgit2;

/**
* Lookup a tree object from the repository.
*
* @param[out] out Pointer to the looked up tree
* @param repo The repo to use when locating the tree.
* @param id Identity of the tree to locate.
* @return 0 or an error code
*/
git_tree_lookup :: (out: **git_tree, repo: *git_repository, id: *git_oid) -> s32 #foreign libgit2;

/**
* Lookup a tree object from the repository,
* given a prefix of its identifier (short id).
*
* @see git_object_lookup_prefix
*
* @param out pointer to the looked up tree
* @param repo the repo to use when locating the tree.
* @param id identity of the tree to locate.
* @param len the length of the short identifier
* @return 0 or an error code
*/
git_tree_lookup_prefix :: (out: **git_tree, repo: *git_repository, id: *git_oid, len: u64) -> s32 #foreign libgit2;

/**
* Close an open tree
*
* You can no longer use the git_tree pointer after this call.
*
* IMPORTANT: You MUST call this method when you stop using a tree to
* release memory. Failure to do so will cause a memory leak.
*
* @param tree The tree to close
*/
git_tree_free :: (tree: *git_tree) -> void #foreign libgit2;

/**
* Get the id of a tree.
*
* @param tree a previously loaded tree.
* @return object identity for the tree.
*/
git_tree_id :: (tree: *git_tree) -> *git_oid #foreign libgit2;

/**
* Get the repository that contains the tree.
*
* @param tree A previously loaded tree.
* @return Repository that contains this tree.
*/
git_tree_owner :: (tree: *git_tree) -> *git_repository #foreign libgit2;

/**
* Get the number of entries listed in a tree
*
* @param tree a previously loaded tree.
* @return the number of entries in the tree
*/
git_tree_entrycount :: (tree: *git_tree) -> u64 #foreign libgit2;

/**
* Lookup a tree entry by its filename
*
* This returns a git_tree_entry that is owned by the git_tree.  You don't
* have to free it, but you must not use it after the git_tree is released.
*
* @param tree a previously loaded tree.
* @param filename the filename of the desired entry
* @return the tree entry; NULL if not found
*/
git_tree_entry_byname :: (tree: *git_tree, filename: *u8) -> *git_tree_entry #foreign libgit2;

/**
* Lookup a tree entry by its position in the tree
*
* This returns a git_tree_entry that is owned by the git_tree.  You don't
* have to free it, but you must not use it after the git_tree is released.
*
* @param tree a previously loaded tree.
* @param idx the position in the entry list
* @return the tree entry; NULL if not found
*/
git_tree_entry_byindex :: (tree: *git_tree, idx: u64) -> *git_tree_entry #foreign libgit2;

/**
* Lookup a tree entry by SHA value.
*
* This returns a git_tree_entry that is owned by the git_tree.  You don't
* have to free it, but you must not use it after the git_tree is released.
*
* Warning: this must examine every entry in the tree, so it is not fast.
*
* @param tree a previously loaded tree.
* @param id the sha being looked for
* @return the tree entry; NULL if not found
*/
git_tree_entry_byid :: (tree: *git_tree, id: *git_oid) -> *git_tree_entry #foreign libgit2;

/**
* Retrieve a tree entry contained in a tree or in any of its subtrees,
* given its relative path.
*
* Unlike the other lookup functions, the returned tree entry is owned by
* the user and must be freed explicitly with `git_tree_entry_free()`.
*
* @param out Pointer where to store the tree entry
* @param root Previously loaded tree which is the root of the relative path
* @param path Path to the contained entry
* @return 0 on success; GIT_ENOTFOUND if the path does not exist
*/
git_tree_entry_bypath :: (out: **git_tree_entry, root: *git_tree, path: *u8) -> s32 #foreign libgit2;

/**
* Duplicate a tree entry
*
* Create a copy of a tree entry. The returned copy is owned by the user,
* and must be freed explicitly with `git_tree_entry_free()`.
*
* @param dest pointer where to store the copy
* @param source tree entry to duplicate
* @return 0 or an error code
*/
git_tree_entry_dup :: (dest: **git_tree_entry, source: *git_tree_entry) -> s32 #foreign libgit2;

/**
* Free a user-owned tree entry
*
* IMPORTANT: This function is only needed for tree entries owned by the
* user, such as the ones returned by `git_tree_entry_dup()` or
* `git_tree_entry_bypath()`.
*
* @param entry The entry to free
*/
git_tree_entry_free :: (entry: *git_tree_entry) -> void #foreign libgit2;

/**
* Get the filename of a tree entry
*
* @param entry a tree entry
* @return the name of the file
*/
git_tree_entry_name :: (entry: *git_tree_entry) -> *u8 #foreign libgit2;

/**
* Get the id of the object pointed by the entry
*
* @param entry a tree entry
* @return the oid of the object
*/
git_tree_entry_id :: (entry: *git_tree_entry) -> *git_oid #foreign libgit2;

/**
* Get the type of the object pointed by the entry
*
* @param entry a tree entry
* @return the type of the pointed object
*/
git_tree_entry_type :: (entry: *git_tree_entry) -> git_object_t #foreign libgit2;

/**
* Get the UNIX file attributes of a tree entry
*
* @param entry a tree entry
* @return filemode as an integer
*/
git_tree_entry_filemode :: (entry: *git_tree_entry) -> git_filemode_t #foreign libgit2;

/**
* Get the raw UNIX file attributes of a tree entry
*
* This function does not perform any normalization and is only useful
* if you need to be able to recreate the original tree object.
*
* @param entry a tree entry
* @return filemode as an integer
*/
git_tree_entry_filemode_raw :: (entry: *git_tree_entry) -> git_filemode_t #foreign libgit2;

/**
* Compare two tree entries
*
* @param e1 first tree entry
* @param e2 second tree entry
* @return <0 if e1 is before e2, 0 if e1 == e2, >0 if e1 is after e2
*/
git_tree_entry_cmp :: (e1: *git_tree_entry, e2: *git_tree_entry) -> s32 #foreign libgit2;

/**
* Convert a tree entry to the git_object it points to.
*
* You must call `git_object_free()` on the object when you are done with it.
*
* @param object_out pointer to the converted object
* @param repo repository where to lookup the pointed object
* @param entry a tree entry
* @return 0 or an error code
*/
git_tree_entry_to_object :: (object_out: **git_object, repo: *git_repository, entry: *git_tree_entry) -> s32 #foreign libgit2;

/**
* Create a new tree builder.
*
* The tree builder can be used to create or modify trees in memory and
* write them as tree objects to the database.
*
* If the `source` parameter is not NULL, the tree builder will be
* initialized with the entries of the given tree.
*
* If the `source` parameter is NULL, the tree builder will start with no
* entries and will have to be filled manually.
*
* @param out Pointer where to store the tree builder
* @param repo Repository in which to store the object
* @param source Source tree to initialize the builder (optional)
* @return 0 on success; error code otherwise
*/
git_treebuilder_new :: (out: **git_treebuilder, repo: *git_repository, source: *git_tree) -> s32 #foreign libgit2;

/**
* Clear all the entries in the builder
*
* @param bld Builder to clear
* @return 0 on success; error code otherwise
*/
git_treebuilder_clear :: (bld: *git_treebuilder) -> s32 #foreign libgit2;

/**
* Get the number of entries listed in a treebuilder
*
* @param bld a previously loaded treebuilder.
* @return the number of entries in the treebuilder
*/
git_treebuilder_entrycount :: (bld: *git_treebuilder) -> u64 #foreign libgit2;

/**
* Free a tree builder
*
* This will clear all the entries and free to builder.
* Failing to free the builder after you're done using it
* will result in a memory leak
*
* @param bld Builder to free
*/
git_treebuilder_free :: (bld: *git_treebuilder) -> void #foreign libgit2;

/**
* Get an entry from the builder from its filename
*
* The returned entry is owned by the builder and should
* not be freed manually.
*
* @param bld Tree builder
* @param filename Name of the entry
* @return pointer to the entry; NULL if not found
*/
git_treebuilder_get :: (bld: *git_treebuilder, filename: *u8) -> *git_tree_entry #foreign libgit2;

/**
* Add or update an entry to the builder
*
* Insert a new entry for `filename` in the builder with the
* given attributes.
*
* If an entry named `filename` already exists, its attributes
* will be updated with the given ones.
*
* The optional pointer `out` can be used to retrieve a pointer to the
* newly created/updated entry.  Pass NULL if you do not need it. The
* pointer may not be valid past the next operation in this
* builder. Duplicate the entry if you want to keep it.
*
* By default the entry that you are inserting will be checked for
* validity; that it exists in the object database and is of the
* correct type.  If you do not want this behavior, set the
* `GIT_OPT_ENABLE_STRICT_OBJECT_CREATION` library option to false.
*
* @param out Pointer to store the entry (optional)
* @param bld Tree builder
* @param filename Filename of the entry
* @param id SHA1 oid of the entry
* @param filemode Folder attributes of the entry. This parameter must
*			be valued with one of the following entries: 0040000, 0100644,
*			0100755, 0120000 or 0160000.
* @return 0 or an error code
*/
git_treebuilder_insert :: (out: **git_tree_entry, bld: *git_treebuilder, filename: *u8, id: *git_oid, filemode: git_filemode_t) -> s32 #foreign libgit2;

/**
* Remove an entry from the builder by its filename
*
* @param bld Tree builder
* @param filename Filename of the entry to remove
* @return 0 or an error code
*/
git_treebuilder_remove :: (bld: *git_treebuilder, filename: *u8) -> s32 #foreign libgit2;

/**
* Callback for git_treebuilder_filter
*
* The return value is treated as a boolean, with zero indicating that the
* entry should be left alone and any non-zero value meaning that the
* entry should be removed from the treebuilder list (i.e. filtered out).
*
* @param entry the tree entry for the callback to examine
* @param payload the payload from the caller
* @return 0 to do nothing, non-zero to remove the entry
*/
git_treebuilder_filter_cb :: #type (entry: *git_tree_entry, payload: *void) -> s32 #c_call;

/**
* Selectively remove entries in the tree
*
* The `filter` callback will be called for each entry in the tree with a
* pointer to the entry and the provided `payload`; if the callback returns
* non-zero, the entry will be filtered (removed from the builder).
*
* @param bld Tree builder
* @param filter Callback to filter entries
* @param payload Extra data to pass to filter callback
* @return 0 on success, non-zero callback return value, or error code
*/
git_treebuilder_filter :: (bld: *git_treebuilder, filter: git_treebuilder_filter_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Write the contents of the tree builder as a tree object
*
* The tree builder will be written to the given `repo`, and its
* identifying SHA1 hash will be stored in the `id` pointer.
*
* @param id Pointer to store the OID of the newly written tree
* @param bld Tree builder to write
* @return 0 or an error code
*/
git_treebuilder_write :: (id: *git_oid, bld: *git_treebuilder) -> s32 #foreign libgit2;

/**
* Callback for the tree traversal method.
*
* @param root the current (relative) root to the entry
* @param entry the tree entry
* @param payload the caller-provided callback payload
* @return a positive value to skip the entry, a negative value to stop the walk
*/
git_treewalk_cb :: #type (root: *u8, entry: *git_tree_entry, payload: *void) -> s32 #c_call;

/** Tree traversal modes */
git_treewalk_mode :: enum s32 {
    PRE  :: 0;
    POST :: 1;
}

/**
* Traverse the entries in a tree and its subtrees in post or pre order.
*
* The entries will be traversed in the specified order, children subtrees
* will be automatically loaded as required, and the `callback` will be
* called once per entry with the current (relative) root for the entry and
* the entry data itself.
*
* If the callback returns a positive value, the passed entry will be
* skipped on the traversal (in pre mode). A negative value stops the walk.
*
* @param tree The tree to walk
* @param mode Traversal mode (pre or post-order)
* @param callback Function to call on each tree entry
* @param payload Opaque pointer to be passed on each callback
* @return 0 or an error code
*/
git_tree_walk :: (tree: *git_tree, mode: git_treewalk_mode, callback: git_treewalk_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Create an in-memory copy of a tree. The copy must be explicitly
* free'd or it will leak.
*
* @param out Pointer to store the copy of the tree
* @param source Original tree to copy
* @return 0
*/
git_tree_dup :: (out: **git_tree, source: *git_tree) -> s32 #foreign libgit2;

/**
* The kind of update to perform
*/
git_tree_update_t :: enum s32 {
    UPSERT :: 0;

    REMOVE :: 1;
}

/**
* An action to perform during the update of a tree
*/
git_tree_update :: struct {
    /** Update action. If it's an removal, only the path is looked at */
    action:   git_tree_update_t;

    /** The entry's id */
    id:       git_oid;

    /** The filemode/kind of object */
    filemode: git_filemode_t;

    /** The full path from the root tree */
    path:     *u8;
}

/**
* Create a tree based on another one with the specified modifications
*
* Given the `baseline` perform the changes described in the list of
* `updates` and create a new tree.
*
* This function is optimized for common file/directory addition, removal and
* replacement in trees. It is much more efficient than reading the tree into a
* `git_index` and modifying that, but in exchange it is not as flexible.
*
* Deleting and adding the same entry is undefined behaviour, changing
* a tree to a blob or viceversa is not supported.
*
* @param out id of the new tree
* @param repo the repository in which to create the tree, must be the
* same as for `baseline`
* @param baseline the tree to base these changes on
* @param nupdates the number of elements in the update list
* @param updates the list of updates to perform
* @return 0 or an error code
*/
git_tree_create_updated :: (out: *git_oid, repo: *git_repository, baseline: *git_tree, nupdates: u64, updates: *git_tree_update) -> s32 #foreign libgit2;

/** Array of strings */
git_strarray :: struct {
    strings: **u8;
    count:   u64;
}

/**
* Free the strings contained in a string array.  This method should
* be called on `git_strarray` objects that were provided by the
* library.  Not doing so, will result in a memory leak.
*
* This does not free the `git_strarray` itself, since the library will
* never allocate that object directly itself.
*
* @param array The git_strarray that contains strings to free
*/
git_strarray_dispose :: (array: *git_strarray) -> void #foreign libgit2;

/**
* Lookup a reference by name in a repository.
*
* The returned reference must be freed by the user.
*
* The name will be checked for validity.
* See `git_reference_symbolic_create()` for rules about valid names.
*
* @param[out] out pointer to the looked-up reference
* @param repo the repository to look up the reference
* @param name the long name for the reference (e.g. HEAD, refs/heads/master, refs/tags/v0.1.0, ...)
* @return 0 on success, GIT_ENOTFOUND, GIT_EINVALIDSPEC or an error code.
*/
git_reference_lookup :: (out: **git_reference, repo: *git_repository, name: *u8) -> s32 #foreign libgit2;

/**
* Lookup a reference by name and resolve immediately to OID.
*
* This function provides a quick way to resolve a reference name straight
* through to the object id that it refers to.  This avoids having to
* allocate or free any `git_reference` objects for simple situations.
*
* The name will be checked for validity.
* See `git_reference_symbolic_create()` for rules about valid names.
*
* @param out Pointer to oid to be filled in
* @param repo The repository in which to look up the reference
* @param name The long name for the reference (e.g. HEAD, refs/heads/master, refs/tags/v0.1.0, ...)
* @return 0 on success, GIT_ENOTFOUND, GIT_EINVALIDSPEC or an error code.
*/
git_reference_name_to_id :: (out: *git_oid, repo: *git_repository, name: *u8) -> s32 #foreign libgit2;

/**
* Lookup a reference by DWIMing its short name
*
* Apply the git precedence rules to the given shorthand to determine
* which reference the user is referring to.
*
* @param out pointer in which to store the reference
* @param repo the repository in which to look
* @param shorthand the short name for the reference
* @return 0 or an error code
*/
git_reference_dwim :: (out: **git_reference, repo: *git_repository, shorthand: *u8) -> s32 #foreign libgit2;

/**
* Conditionally create a new symbolic reference.
*
* A symbolic reference is a reference name that refers to another
* reference name.  If the other name moves, the symbolic name will move,
* too.  As a simple example, the "HEAD" reference might refer to
* "refs/heads/master" while on the "master" branch of a repository.
*
* The symbolic reference will be created in the repository and written to
* the disk.  The generated reference object must be freed by the user.
*
* Valid reference names must follow one of two patterns:
*
* 1. Top-level names must contain only capital letters and underscores,
*    and must begin and end with a letter. (e.g. "HEAD", "ORIG_HEAD").
* 2. Names prefixed with "refs/" can be almost anything.  You must avoid
*    the characters '~', '^', ':', '\\', '?', '[', and '*', and the
*    sequences ".." and "@{" which have special meaning to revparse.
*
* This function will return an error if a reference already exists with the
* given name unless `force` is true, in which case it will be overwritten.
*
* The message for the reflog will be ignored if the reference does
* not belong in the standard set (HEAD, branches and remote-tracking
* branches) and it does not have a reflog.
*
* It will return GIT_EMODIFIED if the reference's value at the time
* of updating does not match the one passed through `current_value`
* (i.e. if the ref has changed since the user read it).
*
* If `current_value` is all zeros, this function will return GIT_EMODIFIED
* if the ref already exists.
*
* @param out Pointer to the newly created reference
* @param repo Repository where that reference will live
* @param name The name of the reference
* @param target The target of the reference
* @param force Overwrite existing references
* @param current_value The expected value of the reference when updating
* @param log_message The one line long message to be appended to the reflog
* @return 0 on success, GIT_EEXISTS, GIT_EINVALIDSPEC, GIT_EMODIFIED or an error code
*/
git_reference_symbolic_create_matching :: (out: **git_reference, repo: *git_repository, name: *u8, target: *u8, force: s32, current_value: *u8, log_message: *u8) -> s32 #foreign libgit2;

/**
* Create a new symbolic reference.
*
* A symbolic reference is a reference name that refers to another
* reference name.  If the other name moves, the symbolic name will move,
* too.  As a simple example, the "HEAD" reference might refer to
* "refs/heads/master" while on the "master" branch of a repository.
*
* The symbolic reference will be created in the repository and written to
* the disk.  The generated reference object must be freed by the user.
*
* Valid reference names must follow one of two patterns:
*
* 1. Top-level names must contain only capital letters and underscores,
*    and must begin and end with a letter. (e.g. "HEAD", "ORIG_HEAD").
* 2. Names prefixed with "refs/" can be almost anything.  You must avoid
*    the characters '~', '^', ':', '\\', '?', '[', and '*', and the
*    sequences ".." and "@{" which have special meaning to revparse.
*
* This function will return an error if a reference already exists with the
* given name unless `force` is true, in which case it will be overwritten.
*
* The message for the reflog will be ignored if the reference does
* not belong in the standard set (HEAD, branches and remote-tracking
* branches) and it does not have a reflog.
*
* @param out Pointer to the newly created reference
* @param repo Repository where that reference will live
* @param name The name of the reference
* @param target The target of the reference
* @param force Overwrite existing references
* @param log_message The one line long message to be appended to the reflog
* @return 0 on success, GIT_EEXISTS, GIT_EINVALIDSPEC or an error code
*/
git_reference_symbolic_create :: (out: **git_reference, repo: *git_repository, name: *u8, target: *u8, force: s32, log_message: *u8) -> s32 #foreign libgit2;

/**
* Create a new direct reference.
*
* A direct reference (also called an object id reference) refers directly
* to a specific object id (a.k.a. OID or SHA) in the repository.  The id
* permanently refers to the object (although the reference itself can be
* moved).  For example, in libgit2 the direct ref "refs/tags/v0.17.0"
* refers to OID 5b9fac39d8a76b9139667c26a63e6b3f204b3977.
*
* The direct reference will be created in the repository and written to
* the disk.  The generated reference object must be freed by the user.
*
* Valid reference names must follow one of two patterns:
*
* 1. Top-level names must contain only capital letters and underscores,
*    and must begin and end with a letter. (e.g. "HEAD", "ORIG_HEAD").
* 2. Names prefixed with "refs/" can be almost anything.  You must avoid
*    the characters '~', '^', ':', '\\', '?', '[', and '*', and the
*    sequences ".." and "@{" which have special meaning to revparse.
*
* This function will return an error if a reference already exists with the
* given name unless `force` is true, in which case it will be overwritten.
*
* The message for the reflog will be ignored if the reference does
* not belong in the standard set (HEAD, branches and remote-tracking
* branches) and it does not have a reflog.
*
* @param out Pointer to the newly created reference
* @param repo Repository where that reference will live
* @param name The name of the reference
* @param id The object id pointed to by the reference.
* @param force Overwrite existing references
* @param log_message The one line long message to be appended to the reflog
* @return 0 on success, GIT_EEXISTS, GIT_EINVALIDSPEC or an error code
*/
git_reference_create :: (out: **git_reference, repo: *git_repository, name: *u8, id: *git_oid, force: s32, log_message: *u8) -> s32 #foreign libgit2;

/**
* Conditionally create new direct reference
*
* A direct reference (also called an object id reference) refers directly
* to a specific object id (a.k.a. OID or SHA) in the repository.  The id
* permanently refers to the object (although the reference itself can be
* moved).  For example, in libgit2 the direct ref "refs/tags/v0.17.0"
* refers to OID 5b9fac39d8a76b9139667c26a63e6b3f204b3977.
*
* The direct reference will be created in the repository and written to
* the disk.  The generated reference object must be freed by the user.
*
* Valid reference names must follow one of two patterns:
*
* 1. Top-level names must contain only capital letters and underscores,
*    and must begin and end with a letter. (e.g. "HEAD", "ORIG_HEAD").
* 2. Names prefixed with "refs/" can be almost anything.  You must avoid
*    the characters '~', '^', ':', '\\', '?', '[', and '*', and the
*    sequences ".." and "@{" which have special meaning to revparse.
*
* This function will return an error if a reference already exists with the
* given name unless `force` is true, in which case it will be overwritten.
*
* The message for the reflog will be ignored if the reference does
* not belong in the standard set (HEAD, branches and remote-tracking
* branches) and it does not have a reflog.
*
* It will return GIT_EMODIFIED if the reference's value at the time
* of updating does not match the one passed through `current_id`
* (i.e. if the ref has changed since the user read it).
*
* @param out Pointer to the newly created reference
* @param repo Repository where that reference will live
* @param name The name of the reference
* @param id The object id pointed to by the reference.
* @param force Overwrite existing references
* @param current_id The expected value of the reference at the time of update
* @param log_message The one line long message to be appended to the reflog
* @return 0 on success, GIT_EMODIFIED if the value of the reference
* has changed, GIT_EEXISTS, GIT_EINVALIDSPEC or an error code
*/
git_reference_create_matching :: (out: **git_reference, repo: *git_repository, name: *u8, id: *git_oid, force: s32, current_id: *git_oid, log_message: *u8) -> s32 #foreign libgit2;

/**
* Get the OID pointed to by a direct reference.
*
* Only available if the reference is direct (i.e. an object id reference,
* not a symbolic one).
*
* To find the OID of a symbolic ref, call `git_reference_resolve()` and
* then this function (or maybe use `git_reference_name_to_id()` to
* directly resolve a reference name all the way through to an OID).
*
* @param ref The reference
* @return a pointer to the oid if available, NULL otherwise
*/
git_reference_target :: (ref: *git_reference) -> *git_oid #foreign libgit2;

/**
* Return the peeled OID target of this reference.
*
* This peeled OID only applies to direct references that point to
* a hard Tag object: it is the result of peeling such Tag.
*
* @param ref The reference
* @return a pointer to the oid if available, NULL otherwise
*/
git_reference_target_peel :: (ref: *git_reference) -> *git_oid #foreign libgit2;

/**
* Get full name to the reference pointed to by a symbolic reference.
*
* Only available if the reference is symbolic.
*
* @param ref The reference
* @return a pointer to the name if available, NULL otherwise
*/
git_reference_symbolic_target :: (ref: *git_reference) -> *u8 #foreign libgit2;

/**
* Get the type of a reference.
*
* Either direct (GIT_REFERENCE_DIRECT) or symbolic (GIT_REFERENCE_SYMBOLIC)
*
* @param ref The reference
* @return the type
*/
git_reference_type :: (ref: *git_reference) -> git_reference_t #foreign libgit2;

/**
* Get the full name of a reference.
*
* See `git_reference_symbolic_create()` for rules about valid names.
*
* @param ref The reference
* @return the full name for the ref
*/
git_reference_name :: (ref: *git_reference) -> *u8 #foreign libgit2;

/**
* Resolve a symbolic reference to a direct reference.
*
* This method iteratively peels a symbolic reference until it resolves to
* a direct reference to an OID.
*
* The peeled reference is returned in the `resolved_ref` argument, and
* must be freed manually once it's no longer needed.
*
* If a direct reference is passed as an argument, a copy of that
* reference is returned. This copy must be manually freed too.
*
* @param out Pointer to the peeled reference
* @param ref The reference
* @return 0 or an error code
*/
git_reference_resolve :: (out: **git_reference, ref: *git_reference) -> s32 #foreign libgit2;

/**
* Get the repository where a reference resides.
*
* @param ref The reference
* @return a pointer to the repo
*/
git_reference_owner :: (ref: *git_reference) -> *git_repository #foreign libgit2;

/**
* Create a new reference with the same name as the given reference but a
* different symbolic target. The reference must be a symbolic reference,
* otherwise this will fail.
*
* The new reference will be written to disk, overwriting the given reference.
*
* The target name will be checked for validity.
* See `git_reference_symbolic_create()` for rules about valid names.
*
* The message for the reflog will be ignored if the reference does
* not belong in the standard set (HEAD, branches and remote-tracking
* branches) and it does not have a reflog.
*
* @param out Pointer to the newly created reference
* @param ref The reference
* @param target The new target for the reference
* @param log_message The one line long message to be appended to the reflog
* @return 0 on success, GIT_EINVALIDSPEC or an error code
*/
git_reference_symbolic_set_target :: (out: **git_reference, ref: *git_reference, target: *u8, log_message: *u8) -> s32 #foreign libgit2;

/**
* Conditionally create a new reference with the same name as the given reference but a
* different OID target. The reference must be a direct reference, otherwise
* this will fail.
*
* The new reference will be written to disk, overwriting the given reference.
*
* @param out Pointer to the newly created reference
* @param ref The reference
* @param id The new target OID for the reference
* @param log_message The one line long message to be appended to the reflog
* @return 0 on success, GIT_EMODIFIED if the value of the reference
* has changed since it was read, or an error code
*/
git_reference_set_target :: (out: **git_reference, ref: *git_reference, id: *git_oid, log_message: *u8) -> s32 #foreign libgit2;

/**
* Rename an existing reference.
*
* This method works for both direct and symbolic references.
*
* The new name will be checked for validity.
* See `git_reference_symbolic_create()` for rules about valid names.
*
* If the `force` flag is not enabled, and there's already
* a reference with the given name, the renaming will fail.
*
* IMPORTANT:
* The user needs to write a proper reflog entry if the
* reflog is enabled for the repository. We only rename
* the reflog if it exists.
*
* @param[out] new_ref The new reference
* @param ref The reference to rename
* @param new_name The new name for the reference
* @param force Overwrite an existing reference
* @param log_message The one line long message to be appended to the reflog
* @return 0 on success, GIT_EINVALIDSPEC, GIT_EEXISTS or an error code
*
*/
git_reference_rename :: (new_ref: **git_reference, ref: *git_reference, new_name: *u8, force: s32, log_message: *u8) -> s32 #foreign libgit2;

/**
* Delete an existing reference.
*
* This method works for both direct and symbolic references.  The reference
* will be immediately removed on disk but the memory will not be freed.
* Callers must call `git_reference_free`.
*
* This function will return an error if the reference has changed
* from the time it was looked up.
*
* @param ref The reference to remove
* @return 0, GIT_EMODIFIED or an error code
*/
git_reference_delete :: (ref: *git_reference) -> s32 #foreign libgit2;

/**
* Delete an existing reference by name
*
* This method removes the named reference from the repository without
* looking at its old value.
*
* @param repo The repository to remove the reference from
* @param name The reference to remove
* @return 0 or an error code
*/
git_reference_remove :: (repo: *git_repository, name: *u8) -> s32 #foreign libgit2;

/**
* Fill a list with all the references that can be found in a repository.
*
* The string array will be filled with the names of all references; these
* values are owned by the user and should be free'd manually when no
* longer needed, using `git_strarray_free()`.
*
* @param array Pointer to a git_strarray structure where
*		the reference names will be stored
* @param repo Repository where to find the refs
* @return 0 or an error code
*/
git_reference_list :: (array: *git_strarray, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Callback used to iterate over references
*
* @see git_reference_foreach
*
* @param reference The reference object
* @param payload Payload passed to git_reference_foreach
* @return non-zero to terminate the iteration
*/
git_reference_foreach_cb :: #type (reference: *git_reference, payload: *void) -> s32 #c_call;

/**
* Callback used to iterate over reference names
*
* @see git_reference_foreach_name
*
* @param name The reference name
* @param payload Payload passed to git_reference_foreach_name
* @return non-zero to terminate the iteration
*/
git_reference_foreach_name_cb :: #type (name: *u8, payload: *void) -> s32 #c_call;

/**
* Perform a callback on each reference in the repository.
*
* The `callback` function will be called for each reference in the
* repository, receiving the reference object and the `payload` value
* passed to this method.  Returning a non-zero value from the callback
* will terminate the iteration.
*
* Note that the callback function is responsible to call `git_reference_free`
* on each reference passed to it.
*
* @param repo Repository where to find the refs
* @param callback Function which will be called for every listed ref
* @param payload Additional data to pass to the callback
* @return 0 on success, non-zero callback return value, or error code
*/
git_reference_foreach :: (repo: *git_repository, callback: git_reference_foreach_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Perform a callback on the fully-qualified name of each reference.
*
* The `callback` function will be called for each reference in the
* repository, receiving the name of the reference and the `payload` value
* passed to this method.  Returning a non-zero value from the callback
* will terminate the iteration.
*
* @param repo Repository where to find the refs
* @param callback Function which will be called for every listed ref name
* @param payload Additional data to pass to the callback
* @return 0 on success, non-zero callback return value, or error code
*/
git_reference_foreach_name :: (repo: *git_repository, callback: git_reference_foreach_name_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Create a copy of an existing reference.
*
* Call `git_reference_free` to free the data.
*
* @param dest pointer where to store the copy
* @param source object to copy
* @return 0 or an error code
*/
git_reference_dup :: (dest: **git_reference, source: *git_reference) -> s32 #foreign libgit2;

/**
* Free the given reference.
*
* @param ref git_reference
*/
git_reference_free :: (ref: *git_reference) -> void #foreign libgit2;

/**
* Compare two references.
*
* @param ref1 The first git_reference
* @param ref2 The second git_reference
* @return 0 if the same, else a stable but meaningless ordering.
*/
git_reference_cmp :: (ref1: *git_reference, ref2: *git_reference) -> s32 #foreign libgit2;

/**
* Create an iterator for the repo's references
*
* @param[out] out pointer in which to store the iterator
* @param repo the repository
* @return 0 or an error code
*/
git_reference_iterator_new :: (out: **git_reference_iterator, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Create an iterator for the repo's references that match the
* specified glob
*
* @param out pointer in which to store the iterator
* @param repo the repository
* @param glob the glob to match against the reference names
* @return 0 or an error code
*/
git_reference_iterator_glob_new :: (out: **git_reference_iterator, repo: *git_repository, glob: *u8) -> s32 #foreign libgit2;

/**
* Get the next reference
*
* @param[out] out pointer in which to store the reference
* @param iter the iterator
* @return 0, GIT_ITEROVER if there are no more; or an error code
*/
git_reference_next :: (out: **git_reference, iter: *git_reference_iterator) -> s32 #foreign libgit2;

/**
* Get the next reference's name
*
* This function is provided for convenience in case only the names
* are interesting as it avoids the allocation of the `git_reference`
* object which `git_reference_next()` needs.
*
* @param out pointer in which to store the string
* @param iter the iterator
* @return 0, GIT_ITEROVER if there are no more; or an error code
*/
git_reference_next_name :: (out: **u8, iter: *git_reference_iterator) -> s32 #foreign libgit2;

/**
* Free the iterator and its associated resources
*
* @param iter the iterator to free
*/
git_reference_iterator_free :: (iter: *git_reference_iterator) -> void #foreign libgit2;

/**
* Perform a callback on each reference in the repository whose name
* matches the given pattern.
*
* This function acts like `git_reference_foreach()` with an additional
* pattern match being applied to the reference name before issuing the
* callback function.  See that function for more information.
*
* The pattern is matched using fnmatch or "glob" style where a '*' matches
* any sequence of letters, a '?' matches any letter, and square brackets
* can be used to define character ranges (such as "[0-9]" for digits).
*
* @param repo Repository where to find the refs
* @param glob Pattern to match (fnmatch-style) against reference name.
* @param callback Function which will be called for every listed ref
* @param payload Additional data to pass to the callback
* @return 0 on success, GIT_EUSER on non-zero callback, or error code
*/
git_reference_foreach_glob :: (repo: *git_repository, glob: *u8, callback: git_reference_foreach_name_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Check if a reflog exists for the specified reference.
*
* @param repo the repository
* @param refname the reference's name
* @return 0 when no reflog can be found, 1 when it exists;
* otherwise an error code.
*/
git_reference_has_log :: (repo: *git_repository, refname: *u8) -> s32 #foreign libgit2;

/**
* Ensure there is a reflog for a particular reference.
*
* Make sure that successive updates to the reference will append to
* its log.
*
* @param repo the repository
* @param refname the reference's name
* @return 0 or an error code.
*/
git_reference_ensure_log :: (repo: *git_repository, refname: *u8) -> s32 #foreign libgit2;

/**
* Check if a reference is a local branch.
*
* @param ref A git reference
*
* @return 1 when the reference lives in the refs/heads
* namespace; 0 otherwise.
*/
git_reference_is_branch :: (ref: *git_reference) -> s32 #foreign libgit2;

/**
* Check if a reference is a remote tracking branch
*
* @param ref A git reference
*
* @return 1 when the reference lives in the refs/remotes
* namespace; 0 otherwise.
*/
git_reference_is_remote :: (ref: *git_reference) -> s32 #foreign libgit2;

/**
* Check if a reference is a tag
*
* @param ref A git reference
*
* @return 1 when the reference lives in the refs/tags
* namespace; 0 otherwise.
*/
git_reference_is_tag :: (ref: *git_reference) -> s32 #foreign libgit2;

/**
* Check if a reference is a note
*
* @param ref A git reference
*
* @return 1 when the reference lives in the refs/notes
* namespace; 0 otherwise.
*/
git_reference_is_note :: (ref: *git_reference) -> s32 #foreign libgit2;

/**
* Normalization options for reference lookup
*/
git_reference_format_t :: enum s32 {
    NORMAL            :: 0;

    ALLOW_ONELEVEL    :: 1;

    REFSPEC_PATTERN   :: 2;

    REFSPEC_SHORTHAND :: 4;
}

/**
* Normalize reference name and check validity.
*
* This will normalize the reference name by removing any leading slash
* '/' characters and collapsing runs of adjacent slashes between name
* components into a single slash.
*
* Once normalized, if the reference name is valid, it will be returned in
* the user allocated buffer.
*
* See `git_reference_symbolic_create()` for rules about valid names.
*
* @param buffer_out User allocated buffer to store normalized name
* @param buffer_size Size of buffer_out
* @param name Reference name to be checked.
* @param flags Flags to constrain name validation rules - see the
*              GIT_REFERENCE_FORMAT constants above.
* @return 0 on success, GIT_EBUFS if buffer is too small, GIT_EINVALIDSPEC
* or an error code.
*/
git_reference_normalize_name :: (buffer_out: *u8, buffer_size: u64, name: *u8, flags: u32) -> s32 #foreign libgit2;

/**
* Recursively peel reference until object of the specified type is found.
*
* The retrieved `peeled` object is owned by the repository
* and should be closed with the `git_object_free` method.
*
* If you pass `GIT_OBJECT_ANY` as the target type, then the object
* will be peeled until a non-tag object is met.
*
* @param[out] out Pointer to the peeled git_object
* @param ref The reference to be processed
* @param type The type of the requested object (GIT_OBJECT_COMMIT,
* GIT_OBJECT_TAG, GIT_OBJECT_TREE, GIT_OBJECT_BLOB or GIT_OBJECT_ANY).
* @return 0 on success, GIT_EAMBIGUOUS, GIT_ENOTFOUND or an error code
*/
git_reference_peel :: (out: **git_object, ref: *git_reference, type: git_object_t) -> s32 #foreign libgit2;

/**
* Ensure the reference name is well-formed.
*
* Valid reference names must follow one of two patterns:
*
* 1. Top-level names must contain only capital letters and underscores,
*    and must begin and end with a letter. (e.g. "HEAD", "ORIG_HEAD").
* 2. Names prefixed with "refs/" can be almost anything.  You must avoid
*    the characters '~', '^', ':', '\\', '?', '[', and '*', and the
*    sequences ".." and "@{" which have special meaning to revparse.
*
* @param valid output pointer to set with validity of given reference name
* @param refname name to be checked.
* @return 0 on success or an error code
*/
git_reference_name_is_valid :: (valid: *s32, refname: *u8) -> s32 #foreign libgit2;

/**
* Get the reference's short name
*
* This will transform the reference name into a name "human-readable"
* version. If no shortname is appropriate, it will return the full
* name.
*
* The memory is owned by the reference and must not be freed.
*
* @param ref a reference
* @return the human-readable version of the name
*/
git_reference_shorthand :: (ref: *git_reference) -> *u8 #foreign libgit2;

/**
* Flags for diff options.  A combination of these flags can be passed
* in via the `flags` value in the `git_diff_options`.
*/
git_diff_option_t :: enum s32 {
    NORMAL                          :: 0;

    REVERSE                         :: 1;

    INCLUDE_IGNORED                 :: 2;

    RECURSE_IGNORED_DIRS            :: 4;

    INCLUDE_UNTRACKED               :: 8;

    RECURSE_UNTRACKED_DIRS          :: 16;

    INCLUDE_UNMODIFIED              :: 32;

    INCLUDE_TYPECHANGE              :: 64;

    INCLUDE_TYPECHANGE_TREES        :: 128;

    IGNORE_FILEMODE                 :: 256;

    IGNORE_SUBMODULES               :: 512;

    IGNORE_CASE                     :: 1024;

    INCLUDE_CASECHANGE              :: 2048;

    DISABLE_PATHSPEC_MATCH          :: 4096;

    SKIP_BINARY_CHECK               :: 8192;

    ENABLE_FAST_UNTRACKED_DIRS      :: 16384;

    UPDATE_INDEX                    :: 32768;

    INCLUDE_UNREADABLE              :: 65536;

    INCLUDE_UNREADABLE_AS_UNTRACKED :: 131072;

    INDENT_HEURISTIC                :: 262144;

    IGNORE_BLANK_LINES              :: 524288;

    FORCE_TEXT                      :: 1048576;

    FORCE_BINARY                    :: 2097152;

    IGNORE_WHITESPACE               :: 4194304;

    IGNORE_WHITESPACE_CHANGE        :: 8388608;

    IGNORE_WHITESPACE_EOL           :: 16777216;

    SHOW_UNTRACKED_CONTENT          :: 33554432;

    SHOW_UNMODIFIED                 :: 67108864;

    PATIENCE                        :: 268435456;

    MINIMAL                         :: 536870912;

    SHOW_BINARY                     :: 1073741824;
}

git_diff :: struct {}

/**
* Flags for the delta object and the file objects on each side.
*
* These flags are used for both the `flags` value of the `git_diff_delta`
* and the flags for the `git_diff_file` objects representing the old and
* new sides of the delta.  Values outside of this public range should be
* considered reserved for internal or future use.
*/
git_diff_flag_t :: enum s32 {
    BINARY     :: 1;
    NOT_BINARY :: 2;
    VALID_ID   :: 4;
    EXISTS     :: 8;
    VALID_SIZE :: 16;
}

/**
* What type of change is described by a git_diff_delta?
*
* `GIT_DELTA_RENAMED` and `GIT_DELTA_COPIED` will only show up if you run
* `git_diff_find_similar()` on the diff object.
*
* `GIT_DELTA_TYPECHANGE` only shows up given `GIT_DIFF_INCLUDE_TYPECHANGE`
* in the option flags (otherwise type changes will be split into ADDED /
* DELETED pairs).
*/
git_delta_t :: enum s32 {
    UNMODIFIED :: 0;
    ADDED      :: 1;
    DELETED    :: 2;
    MODIFIED   :: 3;
    RENAMED    :: 4;
    COPIED     :: 5;
    IGNORED    :: 6;
    UNTRACKED  :: 7;
    TYPECHANGE :: 8;
    UNREADABLE :: 9;
    CONFLICTED :: 10;
}

/**
* Description of one side of a delta.
*
* Although this is called a "file", it could represent a file, a symbolic
* link, a submodule commit id, or even a tree (although that only if you
* are tracking type changes or ignored/untracked directories).
*/
git_diff_file :: struct {
    /**
    * The `git_oid` of the item.  If the entry represents an
    * absent side of a diff (e.g. the `old_file` of a `GIT_DELTA_ADDED` delta),
    * then the oid will be zeroes.
    */
    id:        git_oid;

    /**
    * The NUL-terminated path to the entry relative to the working
    * directory of the repository.
    */
    path:      *u8;

    /**
    * The size of the entry in bytes.
    */
    size:      git_object_size_t;

    /**
    * A combination of the `git_diff_flag_t` types
    */
    flags:     u32;

    /**
    * Roughly, the stat() `st_mode` value for the item.  This will
    * be restricted to one of the `git_filemode_t` values.
    */
    mode:      u16;

    /**
    * Represents the known length of the `id` field, when
    * converted to a hex string.  It is generally `GIT_OID_SHA1_HEXSIZE`, unless this
    * delta was created from reading a patch file, in which case it may be
    * abbreviated to something reasonable, like 7 characters.
    */
    id_abbrev: u16;
}

/**
* Description of changes to one entry.
*
* A `delta` is a file pair with an old and new revision.  The old version
* may be absent if the file was just created and the new version may be
* absent if the file was deleted.  A diff is mostly just a list of deltas.
*
* When iterating over a diff, this will be passed to most callbacks and
* you can use the contents to understand exactly what has changed.
*
* The `old_file` represents the "from" side of the diff and the `new_file`
* represents to "to" side of the diff.  What those means depend on the
* function that was used to generate the diff and will be documented below.
* You can also use the `GIT_DIFF_REVERSE` flag to flip it around.
*
* Although the two sides of the delta are named "old_file" and "new_file",
* they actually may correspond to entries that represent a file, a symbolic
* link, a submodule commit id, or even a tree (if you are tracking type
* changes or ignored/untracked directories).
*
* Under some circumstances, in the name of efficiency, not all fields will
* be filled in, but we generally try to fill in as much as possible.  One
* example is that the "flags" field may not have either the `BINARY` or the
* `NOT_BINARY` flag set to avoid examining file contents if you do not pass
* in hunk and/or line callbacks to the diff foreach iteration function.  It
* will just use the git attributes for those files.
*
* The similarity score is zero unless you call `git_diff_find_similar()`
* which does a similarity analysis of files in the diff.  Use that
* function to do rename and copy detection, and to split heavily modified
* files in add/delete pairs.  After that call, deltas with a status of
* GIT_DELTA_RENAMED or GIT_DELTA_COPIED will have a similarity score
* between 0 and 100 indicating how similar the old and new sides are.
*
* If you ask `git_diff_find_similar` to find heavily modified files to
* break, but to not *actually* break the records, then GIT_DELTA_MODIFIED
* records may have a non-zero similarity score if the self-similarity is
* below the split threshold.  To display this value like core Git, invert
* the score (a la `printf("M%03d", 100 - delta->similarity)`).
*/
git_diff_delta :: struct {
    status:     git_delta_t;
    flags:      u32; /**< git_diff_flag_t values */
    similarity: u16; /**< for RENAMED and COPIED, value 0-100 */
    nfiles:     u16; /**< number of files in this delta */
    old_file:   git_diff_file;
    new_file:   git_diff_file;
}

/**
* Diff notification callback function.
*
* The callback will be called for each file, just before the `git_diff_delta`
* gets inserted into the diff.
*
* When the callback:
* - returns < 0, the diff process will be aborted.
* - returns > 0, the delta will not be inserted into the diff, but the
*		diff process continues.
* - returns 0, the delta is inserted into the diff, and the diff process
*		continues.
*
* @param diff_so_far the diff structure as it currently exists
* @param delta_to_add the delta that is to be added
* @param matched_pathspec the pathspec
* @param payload the user-specified callback payload
* @return 0 on success, 1 to skip this delta, or an error code
*/
git_diff_notify_cb :: #type (diff_so_far: *git_diff, delta_to_add: *git_diff_delta, matched_pathspec: *u8, payload: *void) -> s32 #c_call;

/**
* Diff progress callback.
*
* Called before each file comparison.
*
* @param diff_so_far The diff being generated.
* @param old_path The path to the old file or NULL.
* @param new_path The path to the new file or NULL.
* @param payload the user-specified callback payload
* @return 0 or an error code
*/
git_diff_progress_cb :: #type (diff_so_far: *git_diff, old_path: *u8, new_path: *u8, payload: *void) -> s32 #c_call;

/**
* Structure describing options about how the diff should be executed.
*
* Setting all values of the structure to zero will yield the default
* values.  Similarly, passing NULL for the options structure will
* give the defaults.  The default values are marked below.
*
*/
git_diff_options :: struct {
    version:           u32; /**< version for the struct */

    /**
    * A combination of `git_diff_option_t` values above.
    * Defaults to GIT_DIFF_NORMAL
    */
    flags:             u32;

    /** Overrides the submodule ignore setting for all submodules in the diff. */
    ignore_submodules: git_submodule_ignore_t;

    /**
    * An array of paths / fnmatch patterns to constrain diff.
    * All paths are included by default.
    */
    pathspec:          git_strarray;

    /**
    * An optional callback function, notifying the consumer of changes to
    * the diff as new deltas are added.
    */
    notify_cb:         git_diff_notify_cb;

    /**
    * An optional callback function, notifying the consumer of which files
    * are being examined as the diff is generated.
    */
    progress_cb:       git_diff_progress_cb;

    /** The payload to pass to the callback functions. */
    payload:           *void;

    /**
    * The number of unchanged lines that define the boundary of a hunk
    * (and to display before and after). Defaults to 3.
    */
    context_lines:     u32;

    /**
    * The maximum number of unchanged lines between hunk boundaries before
    * the hunks will be merged into one. Defaults to 0.
    */
    interhunk_lines:   u32;

    /**
    * The object ID type to emit in diffs; this is used by functions
    * that operate without a repository - namely `git_diff_buffers`,
    * or `git_diff_blobs` and `git_diff_blob_to_buffer` when one blob
    * is `NULL`.
    *
    * This may be omitted (set to `0`). If a repository is available,
    * the object ID format of the repository will be used. If no
    * repository is available then the default is `GIT_OID_SHA`.
    *
    * If this is specified and a repository is available, then the
    * specified `oid_type` must match the repository's object ID
    * format.
    */
    oid_type:          git_oid_t;

    /**
    * The abbreviation length to use when formatting object ids.
    * Defaults to the value of 'core.abbrev' from the config, or 7 if unset.
    */
    id_abbrev:         u16;

    /**
    * A size (in bytes) above which a blob will be marked as binary
    * automatically; pass a negative value to disable.
    * Defaults to 512MB.
    */
    max_size:          git_off_t;

    /**
    * The virtual "directory" prefix for old file names in hunk headers.
    * Default is "a".
    */
    old_prefix:        *u8;

    /**
    * The virtual "directory" prefix for new file names in hunk headers.
    * Defaults to "b".
    */
    new_prefix:        *u8;
}

/**
* Initialize git_diff_options structure
*
* Initializes a `git_diff_options` with default values. Equivalent to creating
* an instance with GIT_DIFF_OPTIONS_INIT.
*
* @param opts The `git_diff_options` struct to initialize.
* @param version The struct version; pass `GIT_DIFF_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_diff_options_init :: (opts: *git_diff_options, version: u32) -> s32 #foreign libgit2;

/**
* When iterating over a diff, callback that will be made per file.
*
* @param delta A pointer to the delta data for the file
* @param progress Goes from 0 to 1 over the diff
* @param payload User-specified pointer from foreach function
* @return 0 or an error code
*/
git_diff_file_cb :: #type (delta: *git_diff_delta, progress: float, payload: *void) -> s32 #c_call;

/**
* When producing a binary diff, the binary data returned will be
* either the deflated full ("literal") contents of the file, or
* the deflated binary delta between the two sides (whichever is
* smaller).
*/
git_diff_binary_t :: enum s32 {
    NONE    :: 0;

    LITERAL :: 1;

    DELTA   :: 2;
}

/** The contents of one of the files in a binary diff. */
git_diff_binary_file :: struct {
    /** The type of binary data for this file. */
    type:        git_diff_binary_t;

    /** The binary data, deflated. */
    data:        *u8;

    /** The length of the binary data. */
    datalen:     u64;

    /** The length of the binary data after inflation. */
    inflatedlen: u64;
}

/**
* Structure describing the binary contents of a diff.
*
* A `binary` file / delta is a file (or pair) for which no text diffs
* should be generated. A diff can contain delta entries that are
* binary, but no diff content will be output for those files. There is
* a base heuristic for binary detection and you can further tune the
* behavior with git attributes or diff flags and option settings.
*/
git_diff_binary :: struct {
    /**
    * Whether there is data in this binary structure or not.
    *
    * If this is `1`, then this was produced and included binary content.
    * If this is `0` then this was generated knowing only that a binary
    * file changed but without providing the data, probably from a patch
    * that said `Binary files a/file.txt and b/file.txt differ`.
    */
    contains_data: u32;
    old_file:      git_diff_binary_file; /**< The contents of the old file. */
    new_file:      git_diff_binary_file; /**< The contents of the new file. */
}

/**
* When iterating over a diff, callback that will be made for
* binary content within the diff.
*
* @param delta the delta
* @param binary the binary content
* @param payload the user-specified callback payload
* @return 0 or an error code
*/
git_diff_binary_cb :: #type (delta: *git_diff_delta, binary: *git_diff_binary, payload: *void) -> s32 #c_call;

/**
* Structure describing a hunk of a diff.
*
* A `hunk` is a span of modified lines in a delta along with some stable
* surrounding context. You can configure the amount of context and other
* properties of how hunks are generated. Each hunk also comes with a
* header that described where it starts and ends in both the old and new
* versions in the delta.
*/
git_diff_hunk :: struct {
    old_start:  s32; /**< Starting line number in old_file */
    old_lines:  s32; /**< Number of lines in old_file */
    new_start:  s32; /**< Starting line number in new_file */
    new_lines:  s32; /**< Number of lines in new_file */
    header_len: u64; /**< Number of bytes in header text */
    header:     [128] u8; /**< Header text, NUL-byte terminated */
}

/**
* When iterating over a diff, callback that will be made per hunk.
*
* @param delta the delta
* @param hunk the hunk
* @param payload the user-specified callback payload
* @return 0 or an error code
*/
git_diff_hunk_cb :: #type (delta: *git_diff_delta, hunk: *git_diff_hunk, payload: *void) -> s32 #c_call;

/**
* Line origin constants.
*
* These values describe where a line came from and will be passed to
* the git_diff_line_cb when iterating over a diff.  There are some
* special origin constants at the end that are used for the text
* output callbacks to demarcate lines that are actually part of
* the file or hunk headers.
*/
git_diff_line_t :: enum s32 {
    CONTEXT       :: 32;
    ADDITION      :: 43;
    DELETION      :: 45;

    CONTEXT_EOFNL :: 61;
    ADD_EOFNL     :: 62;
    DEL_EOFNL     :: 60;

    FILE_HDR      :: 70;
    HUNK_HDR      :: 72;
    BINARY        :: 66;
}

/**
* Structure describing a line (or data span) of a diff.
*
* A `line` is a range of characters inside a hunk.  It could be a context
* line (i.e. in both old and new versions), an added line (i.e. only in
* the new version), or a removed line (i.e. only in the old version).
* Unfortunately, we don't know anything about the encoding of data in the
* file being diffed, so we cannot tell you much about the line content.
* Line data will not be NUL-byte terminated, however, because it will be
* just a span of bytes inside the larger file.
*/
git_diff_line :: struct {
    origin:         u8; /**< A git_diff_line_t value */
    old_lineno:     s32; /**< Line number in old file or -1 for added line */
    new_lineno:     s32; /**< Line number in new file or -1 for deleted line */
    num_lines:      s32; /**< Number of newline characters in content */
    content_len:    u64; /**< Number of bytes of data */
    content_offset: git_off_t; /**< Offset in the original file to the content */
    content:        *u8; /**< Pointer to diff text, not NUL-byte terminated */
}

/**
* When iterating over a diff, callback that will be made per text diff
* line. In this context, the provided range will be NULL.
*
* When printing a diff, callback that will be made to output each line
* of text.  This uses some extra GIT_DIFF_LINE_... constants for output
* of lines of file and hunk headers.
*
* @param delta the delta that contains the line
* @param hunk the hunk that contains the line
* @param line the line in the diff
* @param payload the user-specified callback payload
* @return 0 or an error code
*/
git_diff_line_cb :: #type (delta: *git_diff_delta, hunk: *git_diff_hunk, line: *git_diff_line, payload: *void) -> s32 #c_call;

/**
* Flags to control the behavior of diff rename/copy detection.
*/
git_diff_find_t :: enum s32 {
    FIND_BY_CONFIG                  :: 0;

    FIND_RENAMES                    :: 1;

    FIND_RENAMES_FROM_REWRITES      :: 2;

    FIND_COPIES                     :: 4;

    FIND_COPIES_FROM_UNMODIFIED     :: 8;

    FIND_REWRITES                   :: 16;

    BREAK_REWRITES                  :: 32;

    FIND_AND_BREAK_REWRITES         :: 48;

    FIND_FOR_UNTRACKED              :: 64;

    FIND_ALL                        :: 255;

    FIND_IGNORE_LEADING_WHITESPACE  :: 0;

    FIND_IGNORE_WHITESPACE          :: 4096;

    FIND_DONT_IGNORE_WHITESPACE     :: 8192;

    FIND_EXACT_MATCH_ONLY           :: 16384;

    BREAK_REWRITES_FOR_RENAMES_ONLY :: 32768;

    FIND_REMOVE_UNMODIFIED          :: 65536;
}

/**
* Pluggable similarity metric
*/
git_diff_similarity_metric :: struct {
    file_signature:   #type (out: **void, file: *git_diff_file, fullpath: *u8, payload: *void) -> s32 #c_call;

    buffer_signature: #type (out: **void, file: *git_diff_file, buf: *u8, buflen: u64, payload: *void) -> s32 #c_call;

    free_signature:   #type (sig: *void, payload: *void) -> void #c_call;
    similarity:       #type (score: *s32, siga: *void, sigb: *void, payload: *void) -> s32 #c_call;
    payload:          *void;
}

/**
* Control behavior of rename and copy detection
*
* These options mostly mimic parameters that can be passed to git-diff.
*/
git_diff_find_options :: struct {
    version:                       u32;

    /**
    * Combination of git_diff_find_t values (default GIT_DIFF_FIND_BY_CONFIG).
    * NOTE: if you don't explicitly set this, `diff.renames` could be set
    * to false, resulting in `git_diff_find_similar` doing nothing.
    */
    flags:                         u32;

    /**
    * Threshold above which similar files will be considered renames.
    * This is equivalent to the -M option. Defaults to 50.
    */
    rename_threshold:              u16;

    /**
    * Threshold below which similar files will be eligible to be a rename source.
    * This is equivalent to the first part of the -B option. Defaults to 50.
    */
    rename_from_rewrite_threshold: u16;

    /**
    * Threshold above which similar files will be considered copies.
    * This is equivalent to the -C option. Defaults to 50.
    */
    copy_threshold:                u16;

    /**
    * Threshold below which similar files will be split into a delete/add pair.
    * This is equivalent to the last part of the -B option. Defaults to 60.
    */
    break_rewrite_threshold:       u16;

    /**
    * Maximum number of matches to consider for a particular file.
    *
    * This is a little different from the `-l` option from Git because we
    * will still process up to this many matches before abandoning the search.
    * Defaults to 1000.
    */
    rename_limit:                  u64;

    /**
    * The `metric` option allows you to plug in a custom similarity metric.
    *
    * Set it to NULL to use the default internal metric.
    *
    * The default metric is based on sampling hashes of ranges of data in
    * the file, which is a pretty good similarity approximation that should
    * work fairly well for both text and binary data while still being
    * pretty fast with a fixed memory overhead.
    */
    metric:                        *git_diff_similarity_metric;
}

/**
* Initialize git_diff_find_options structure
*
* Initializes a `git_diff_find_options` with default values. Equivalent to creating
* an instance with GIT_DIFF_FIND_OPTIONS_INIT.
*
* @param opts The `git_diff_find_options` struct to initialize.
* @param version The struct version; pass `GIT_DIFF_FIND_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_diff_find_options_init :: (opts: *git_diff_find_options, version: u32) -> s32 #foreign libgit2;

/**
* Deallocate a diff.
*
* @param diff The previously created diff; cannot be used after free.
*/
git_diff_free :: (diff: *git_diff) -> void #foreign libgit2;

/**
* Create a diff with the difference between two tree objects.
*
* This is equivalent to `git diff <old-tree> <new-tree>`
*
* The first tree will be used for the "old_file" side of the delta and the
* second tree will be used for the "new_file" side of the delta.  You can
* pass NULL to indicate an empty tree, although it is an error to pass
* NULL for both the `old_tree` and `new_tree`.
*
* @param diff Output pointer to a git_diff pointer to be allocated.
* @param repo The repository containing the trees.
* @param old_tree A git_tree object to diff from, or NULL for empty tree.
* @param new_tree A git_tree object to diff to, or NULL for empty tree.
* @param opts Structure with options to influence diff or NULL for defaults.
* @return 0 or an error code.
*/
git_diff_tree_to_tree :: (diff: **git_diff, repo: *git_repository, old_tree: *git_tree, new_tree: *git_tree, opts: *git_diff_options) -> s32 #foreign libgit2;

/**
* Create a diff between a tree and repository index.
*
* This is equivalent to `git diff --cached <treeish>` or if you pass
* the HEAD tree, then like `git diff --cached`.
*
* The tree you pass will be used for the "old_file" side of the delta, and
* the index will be used for the "new_file" side of the delta.
*
* If you pass NULL for the index, then the existing index of the `repo`
* will be used.  In this case, the index will be refreshed from disk
* (if it has changed) before the diff is generated.
*
* @param diff Output pointer to a git_diff pointer to be allocated.
* @param repo The repository containing the tree and index.
* @param old_tree A git_tree object to diff from, or NULL for empty tree.
* @param index The index to diff with; repo index used if NULL.
* @param opts Structure with options to influence diff or NULL for defaults.
* @return 0 or an error code.
*/
git_diff_tree_to_index :: (diff: **git_diff, repo: *git_repository, old_tree: *git_tree, index: *git_index, opts: *git_diff_options) -> s32 #foreign libgit2;

/**
* Create a diff between the repository index and the workdir directory.
*
* This matches the `git diff` command.  See the note below on
* `git_diff_tree_to_workdir` for a discussion of the difference between
* `git diff` and `git diff HEAD` and how to emulate a `git diff <treeish>`
* using libgit2.
*
* The index will be used for the "old_file" side of the delta, and the
* working directory will be used for the "new_file" side of the delta.
*
* If you pass NULL for the index, then the existing index of the `repo`
* will be used.  In this case, the index will be refreshed from disk
* (if it has changed) before the diff is generated.
*
* @param diff Output pointer to a git_diff pointer to be allocated.
* @param repo The repository.
* @param index The index to diff from; repo index used if NULL.
* @param opts Structure with options to influence diff or NULL for defaults.
* @return 0 or an error code.
*/
git_diff_index_to_workdir :: (diff: **git_diff, repo: *git_repository, index: *git_index, opts: *git_diff_options) -> s32 #foreign libgit2;

/**
* Create a diff between a tree and the working directory.
*
* The tree you provide will be used for the "old_file" side of the delta,
* and the working directory will be used for the "new_file" side.
*
* This is not the same as `git diff <treeish>` or `git diff-index
* <treeish>`.  Those commands use information from the index, whereas this
* function strictly returns the differences between the tree and the files
* in the working directory, regardless of the state of the index.  Use
* `git_diff_tree_to_workdir_with_index` to emulate those commands.
*
* To see difference between this and `git_diff_tree_to_workdir_with_index`,
* consider the example of a staged file deletion where the file has then
* been put back into the working dir and further modified.  The
* tree-to-workdir diff for that file is 'modified', but `git diff` would
* show status 'deleted' since there is a staged delete.
*
* @param diff A pointer to a git_diff pointer that will be allocated.
* @param repo The repository containing the tree.
* @param old_tree A git_tree object to diff from, or NULL for empty tree.
* @param opts Structure with options to influence diff or NULL for defaults.
* @return 0 or an error code.
*/
git_diff_tree_to_workdir :: (diff: **git_diff, repo: *git_repository, old_tree: *git_tree, opts: *git_diff_options) -> s32 #foreign libgit2;

/**
* Create a diff between a tree and the working directory using index data
* to account for staged deletes, tracked files, etc.
*
* This emulates `git diff <tree>` by diffing the tree to the index and
* the index to the working directory and blending the results into a
* single diff that includes staged deleted, etc.
*
* @param diff A pointer to a git_diff pointer that will be allocated.
* @param repo The repository containing the tree.
* @param old_tree A git_tree object to diff from, or NULL for empty tree.
* @param opts Structure with options to influence diff or NULL for defaults.
* @return 0 or an error code.
*/
git_diff_tree_to_workdir_with_index :: (diff: **git_diff, repo: *git_repository, old_tree: *git_tree, opts: *git_diff_options) -> s32 #foreign libgit2;

/**
* Create a diff with the difference between two index objects.
*
* The first index will be used for the "old_file" side of the delta and the
* second index will be used for the "new_file" side of the delta.
*
* @param diff Output pointer to a git_diff pointer to be allocated.
* @param repo The repository containing the indexes.
* @param old_index A git_index object to diff from.
* @param new_index A git_index object to diff to.
* @param opts Structure with options to influence diff or NULL for defaults.
* @return 0 or an error code.
*/
git_diff_index_to_index :: (diff: **git_diff, repo: *git_repository, old_index: *git_index, new_index: *git_index, opts: *git_diff_options) -> s32 #foreign libgit2;

/**
* Merge one diff into another.
*
* This merges items from the "from" list into the "onto" list.  The
* resulting diff will have all items that appear in either list.
* If an item appears in both lists, then it will be "merged" to appear
* as if the old version was from the "onto" list and the new version
* is from the "from" list (with the exception that if the item has a
* pending DELETE in the middle, then it will show as deleted).
*
* @param onto Diff to merge into.
* @param from Diff to merge.
* @return 0 or an error code.
*/
git_diff_merge :: (onto: *git_diff, from: *git_diff) -> s32 #foreign libgit2;

/**
* Transform a diff marking file renames, copies, etc.
*
* This modifies a diff in place, replacing old entries that look
* like renames or copies with new entries reflecting those changes.
* This also will, if requested, break modified files into add/remove
* pairs if the amount of change is above a threshold.
*
* @param diff diff to run detection algorithms on
* @param options Control how detection should be run, NULL for defaults
* @return 0 on success, -1 on failure
*/
git_diff_find_similar :: (diff: *git_diff, options: *git_diff_find_options) -> s32 #foreign libgit2;

/**
* Query how many diff records are there in a diff.
*
* @param diff A git_diff generated by one of the above functions
* @return Count of number of deltas in the list
*/
git_diff_num_deltas :: (diff: *git_diff) -> u64 #foreign libgit2;

/**
* Query how many diff deltas are there in a diff filtered by type.
*
* This works just like `git_diff_num_deltas()` with an extra parameter
* that is a `git_delta_t` and returns just the count of how many deltas
* match that particular type.
*
* @param diff A git_diff generated by one of the above functions
* @param type A git_delta_t value to filter the count
* @return Count of number of deltas matching delta_t type
*/
git_diff_num_deltas_of_type :: (diff: *git_diff, type: git_delta_t) -> u64 #foreign libgit2;

/**
* Return the diff delta for an entry in the diff list.
*
* The `git_diff_delta` pointer points to internal data and you do not
* have to release it when you are done with it.  It will go away when
* the * `git_diff` (or any associated `git_patch`) goes away.
*
* Note that the flags on the delta related to whether it has binary
* content or not may not be set if there are no attributes set for the
* file and there has been no reason to load the file data at this point.
* For now, if you need those flags to be up to date, your only option is
* to either use `git_diff_foreach` or create a `git_patch`.
*
* @param diff Diff list object
* @param idx Index into diff list
* @return Pointer to git_diff_delta (or NULL if `idx` out of range)
*/
git_diff_get_delta :: (diff: *git_diff, idx: u64) -> *git_diff_delta #foreign libgit2;

/**
* Check if deltas are sorted case sensitively or insensitively.
*
* @param diff diff to check
* @return 0 if case sensitive, 1 if case is ignored
*/
git_diff_is_sorted_icase :: (diff: *git_diff) -> s32 #foreign libgit2;

/**
* Loop over all deltas in a diff issuing callbacks.
*
* This will iterate through all of the files described in a diff.  You
* should provide a file callback to learn about each file.
*
* The "hunk" and "line" callbacks are optional, and the text diff of the
* files will only be calculated if they are not NULL.  Of course, these
* callbacks will not be invoked for binary files on the diff or for
* files whose only changed is a file mode change.
*
* Returning a non-zero value from any of the callbacks will terminate
* the iteration and return the value to the user.
*
* @param diff A git_diff generated by one of the above functions.
* @param file_cb Callback function to make per file in the diff.
* @param binary_cb Optional callback to make for binary files.
* @param hunk_cb Optional callback to make per hunk of text diff.  This
*                callback is called to describe a range of lines in the
*                diff.  It will not be issued for binary files.
* @param line_cb Optional callback to make per line of diff text.  This
*                same callback will be made for context lines, added, and
*                removed lines, and even for a deleted trailing newline.
* @param payload Reference pointer that will be passed to your callbacks.
* @return 0 on success, non-zero callback return value, or error code
*/
git_diff_foreach :: (diff: *git_diff, file_cb: git_diff_file_cb, binary_cb: git_diff_binary_cb, hunk_cb: git_diff_hunk_cb, line_cb: git_diff_line_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Look up the single character abbreviation for a delta status code.
*
* When you run `git diff --name-status` it uses single letter codes in
* the output such as 'A' for added, 'D' for deleted, 'M' for modified,
* etc.  This function converts a git_delta_t value into these letters for
* your own purposes.  GIT_DELTA_UNTRACKED will return a space (i.e. ' ').
*
* @param status The git_delta_t value to look up
* @return The single character label for that code
*/
git_diff_status_char :: (status: git_delta_t) -> u8 #foreign libgit2;

/**
* Possible output formats for diff data
*/
git_diff_format_t :: enum s32 {
    PATCH        :: 1;
    PATCH_HEADER :: 2;
    RAW          :: 3;
    NAME_ONLY    :: 4;
    NAME_STATUS  :: 5;
    PATCH_ID     :: 6;
}

/**
* Iterate over a diff generating formatted text output.
*
* Returning a non-zero value from the callbacks will terminate the
* iteration and return the non-zero value to the caller.
*
* @param diff A git_diff generated by one of the above functions.
* @param format A git_diff_format_t value to pick the text format.
* @param print_cb Callback to make per line of diff text.
* @param payload Reference pointer that will be passed to your callback.
* @return 0 on success, non-zero callback return value, or error code
*/
git_diff_print :: (diff: *git_diff, format: git_diff_format_t, print_cb: git_diff_line_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Produce the complete formatted text output from a diff into a
* buffer.
*
* @param out A pointer to a user-allocated git_buf that will
*            contain the diff text
* @param diff A git_diff generated by one of the above functions.
* @param format A git_diff_format_t value to pick the text format.
* @return 0 on success or error code
*/
git_diff_to_buf :: (out: *git_buf, diff: *git_diff, format: git_diff_format_t) -> s32 #foreign libgit2;

/**
* Directly run a diff on two blobs.
*
* Compared to a file, a blob lacks some contextual information. As such,
* the `git_diff_file` given to the callback will have some fake data; i.e.
* `mode` will be 0 and `path` will be NULL.
*
* NULL is allowed for either `old_blob` or `new_blob` and will be treated
* as an empty blob, with the `oid` set to NULL in the `git_diff_file` data.
* Passing NULL for both blobs is a noop; no callbacks will be made at all.
*
* We do run a binary content check on the blob content and if either blob
* looks like binary data, the `git_diff_delta` binary attribute will be set
* to 1 and no call to the hunk_cb nor line_cb will be made (unless you pass
* `GIT_DIFF_FORCE_TEXT` of course).
*
* @param old_blob Blob for old side of diff, or NULL for empty blob
* @param old_as_path Treat old blob as if it had this filename; can be NULL
* @param new_blob Blob for new side of diff, or NULL for empty blob
* @param new_as_path Treat new blob as if it had this filename; can be NULL
* @param options Options for diff, or NULL for default options
* @param file_cb Callback for "file"; made once if there is a diff; can be NULL
* @param binary_cb Callback for binary files; can be NULL
* @param hunk_cb Callback for each hunk in diff; can be NULL
* @param line_cb Callback for each line in diff; can be NULL
* @param payload Payload passed to each callback function
* @return 0 on success, non-zero callback return value, or error code
*/
git_diff_blobs :: (old_blob: *git_blob, old_as_path: *u8, new_blob: *git_blob, new_as_path: *u8, options: *git_diff_options, file_cb: git_diff_file_cb, binary_cb: git_diff_binary_cb, hunk_cb: git_diff_hunk_cb, line_cb: git_diff_line_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Directly run a diff between a blob and a buffer.
*
* As with `git_diff_blobs`, comparing a blob and buffer lacks some context,
* so the `git_diff_file` parameters to the callbacks will be faked a la the
* rules for `git_diff_blobs()`.
*
* Passing NULL for `old_blob` will be treated as an empty blob (i.e. the
* `file_cb` will be invoked with GIT_DELTA_ADDED and the diff will be the
* entire content of the buffer added).  Passing NULL to the buffer will do
* the reverse, with GIT_DELTA_REMOVED and blob content removed.
*
* @param old_blob Blob for old side of diff, or NULL for empty blob
* @param old_as_path Treat old blob as if it had this filename; can be NULL
* @param buffer Raw data for new side of diff, or NULL for empty
* @param buffer_len Length of raw data for new side of diff
* @param buffer_as_path Treat buffer as if it had this filename; can be NULL
* @param options Options for diff, or NULL for default options
* @param file_cb Callback for "file"; made once if there is a diff; can be NULL
* @param binary_cb Callback for binary files; can be NULL
* @param hunk_cb Callback for each hunk in diff; can be NULL
* @param line_cb Callback for each line in diff; can be NULL
* @param payload Payload passed to each callback function
* @return 0 on success, non-zero callback return value, or error code
*/
git_diff_blob_to_buffer :: (old_blob: *git_blob, old_as_path: *u8, buffer: *u8, buffer_len: u64, buffer_as_path: *u8, options: *git_diff_options, file_cb: git_diff_file_cb, binary_cb: git_diff_binary_cb, hunk_cb: git_diff_hunk_cb, line_cb: git_diff_line_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Directly run a diff between two buffers.
*
* Even more than with `git_diff_blobs`, comparing two buffer lacks
* context, so the `git_diff_file` parameters to the callbacks will be
* faked a la the rules for `git_diff_blobs()`.
*
* @param old_buffer Raw data for old side of diff, or NULL for empty
* @param old_len Length of the raw data for old side of the diff
* @param old_as_path Treat old buffer as if it had this filename; can be NULL
* @param new_buffer Raw data for new side of diff, or NULL for empty
* @param new_len Length of raw data for new side of diff
* @param new_as_path Treat buffer as if it had this filename; can be NULL
* @param options Options for diff, or NULL for default options
* @param file_cb Callback for "file"; made once if there is a diff; can be NULL
* @param binary_cb Callback for binary files; can be NULL
* @param hunk_cb Callback for each hunk in diff; can be NULL
* @param line_cb Callback for each line in diff; can be NULL
* @param payload Payload passed to each callback function
* @return 0 on success, non-zero callback return value, or error code
*/
git_diff_buffers :: (old_buffer: *void, old_len: u64, old_as_path: *u8, new_buffer: *void, new_len: u64, new_as_path: *u8, options: *git_diff_options, file_cb: git_diff_file_cb, binary_cb: git_diff_binary_cb, hunk_cb: git_diff_hunk_cb, line_cb: git_diff_line_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Options for parsing a diff / patch file.
*/
git_diff_parse_options :: struct {
    version:  u32;
    oid_type: git_oid_t;
}

/**
* Read the contents of a git patch file into a `git_diff` object.
*
* The diff object produced is similar to the one that would be
* produced if you actually produced it computationally by comparing
* two trees, however there may be subtle differences.  For example,
* a patch file likely contains abbreviated object IDs, so the
* object IDs in a `git_diff_delta` produced by this function will
* also be abbreviated.
*
* This function will only read patch files created by a git
* implementation, it will not read unified diffs produced by
* the `diff` program, nor any other types of patch files.
*
* @param out A pointer to a git_diff pointer that will be allocated.
* @param content The contents of a patch file
* @param content_len The length of the patch file contents
* @return 0 or an error code
*/
git_diff_from_buffer :: (out: **git_diff, content: *u8, content_len: u64) -> s32 #foreign libgit2;

git_diff_stats :: struct {}

/**
* Formatting options for diff stats
*/
git_diff_stats_format_t :: enum s32 {
    NONE            :: 0;

    FULL            :: 1;

    SHORT           :: 2;

    NUMBER          :: 4;

    INCLUDE_SUMMARY :: 8;
}

/**
* Accumulate diff statistics for all patches.
*
* @param out Structure containing the diff statistics.
* @param diff A git_diff generated by one of the above functions.
* @return 0 on success; non-zero on error
*/
git_diff_get_stats :: (out: **git_diff_stats, diff: *git_diff) -> s32 #foreign libgit2;

/**
* Get the total number of files changed in a diff
*
* @param stats A `git_diff_stats` generated by one of the above functions.
* @return total number of files changed in the diff
*/
git_diff_stats_files_changed :: (stats: *git_diff_stats) -> u64 #foreign libgit2;

/**
* Get the total number of insertions in a diff
*
* @param stats A `git_diff_stats` generated by one of the above functions.
* @return total number of insertions in the diff
*/
git_diff_stats_insertions :: (stats: *git_diff_stats) -> u64 #foreign libgit2;

/**
* Get the total number of deletions in a diff
*
* @param stats A `git_diff_stats` generated by one of the above functions.
* @return total number of deletions in the diff
*/
git_diff_stats_deletions :: (stats: *git_diff_stats) -> u64 #foreign libgit2;

/**
* Print diff statistics to a `git_buf`.
*
* @param out buffer to store the formatted diff statistics in.
* @param stats A `git_diff_stats` generated by one of the above functions.
* @param format Formatting option.
* @param width Target width for output (only affects GIT_DIFF_STATS_FULL)
* @return 0 on success; non-zero on error
*/
git_diff_stats_to_buf :: (out: *git_buf, stats: *git_diff_stats, format: git_diff_stats_format_t, width: u64) -> s32 #foreign libgit2;

/**
* Deallocate a `git_diff_stats`.
*
* @param stats The previously created statistics object;
* cannot be used after free.
*/
git_diff_stats_free :: (stats: *git_diff_stats) -> void #foreign libgit2;

/**
* Patch ID options structure
*
* Initialize with `GIT_PATCHID_OPTIONS_INIT`. Alternatively, you can
* use `git_diff_patchid_options_init`.
*
*/
git_diff_patchid_options :: struct {
    version: u32;
}

/**
* Initialize git_diff_patchid_options structure
*
* Initializes a `git_diff_patchid_options` with default values. Equivalent to
* creating an instance with `GIT_DIFF_PATCHID_OPTIONS_INIT`.
*
* @param opts The `git_diff_patchid_options` struct to initialize.
* @param version The struct version; pass `GIT_DIFF_PATCHID_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_diff_patchid_options_init :: (opts: *git_diff_patchid_options, version: u32) -> s32 #foreign libgit2;

/**
* Calculate the patch ID for the given patch.
*
* Calculate a stable patch ID for the given patch by summing the
* hash of the file diffs, ignoring whitespace and line numbers.
* This can be used to derive whether two diffs are the same with
* a high probability.
*
* Currently, this function only calculates stable patch IDs, as
* defined in git-patch-id(1), and should in fact generate the
* same IDs as the upstream git project does.
*
* @param out Pointer where the calculated patch ID should be stored
* @param diff The diff to calculate the ID for
* @param opts Options for how to calculate the patch ID. This is
*  intended for future changes, as currently no options are
*  available.
* @return 0 on success, an error code otherwise.
*/
git_diff_patchid :: (out: *git_oid, diff: *git_diff, opts: *git_diff_patchid_options) -> s32 #foreign libgit2;

/**
* When applying a patch, callback that will be made per delta (file).
*
* When the callback:
* - returns < 0, the apply process will be aborted.
* - returns > 0, the delta will not be applied, but the apply process
*      continues
* - returns 0, the delta is applied, and the apply process continues.
*
* @param delta The delta to be applied
* @param payload User-specified payload
* @return 0 if the delta is applied, < 0 if the apply process will be aborted
*	or > 0 if the delta will not be applied.
*/
git_apply_delta_cb :: #type (delta: *git_diff_delta, payload: *void) -> s32 #c_call;

/**
* When applying a patch, callback that will be made per hunk.
*
* When the callback:
* - returns < 0, the apply process will be aborted.
* - returns > 0, the hunk will not be applied, but the apply process
*      continues
* - returns 0, the hunk is applied, and the apply process continues.
*
* @param hunk The hunk to be applied
* @param payload User-specified payload
* @return 0 if the hunk is applied, < 0 if the apply process will be aborted
*	or > 0 if the hunk will not be applied.
*/
git_apply_hunk_cb :: #type (hunk: *git_diff_hunk, payload: *void) -> s32 #c_call;

/**
* Flags controlling the behavior of `git_apply`.
*
* When the callback:
* - returns < 0, the apply process will be aborted.
* - returns > 0, the hunk will not be applied, but the apply process
*      continues
* - returns 0, the hunk is applied, and the apply process continues.
*/
git_apply_flags_t :: enum s32 {
    GIT_APPLY_CHECK :: 1;
}

/**
* Apply options structure.
*
* When the callback:
* - returns < 0, the apply process will be aborted.
* - returns > 0, the hunk will not be applied, but the apply process
*      continues
* - returns 0, the hunk is applied, and the apply process continues.
*
* Initialize with `GIT_APPLY_OPTIONS_INIT`. Alternatively, you can
* use `git_apply_options_init`.
*
* @see git_apply_to_tree
* @see git_apply
*/
git_apply_options :: struct {
    version:  u32; /**< The version */

    /** When applying a patch, callback that will be made per delta (file). */
    delta_cb: git_apply_delta_cb;

    /** When applying a patch, callback that will be made per hunk. */
    hunk_cb:  git_apply_hunk_cb;

    /** Payload passed to both `delta_cb` & `hunk_cb`. */
    payload:  *void;

    /** Bitmask of `git_apply_flags_t` */
    flags:    u32;
}

/**
* Initialize git_apply_options structure
*
* Initialize a `git_apply_options` with default values. Equivalent to creating
* an instance with GIT_APPLY_OPTIONS_INIT.
*
* @param opts The `git_apply_options` struct to initialize.
* @param version The struct version; pass `GIT_APPLY_OPTIONS_VERSION`
* @return 0 on success or -1 on failure.
*/
git_apply_options_init :: (opts: *git_apply_options, version: u32) -> s32 #foreign libgit2;

/**
* Apply a `git_diff` to a `git_tree`, and return the resulting image
* as an index.
*
* @param out the postimage of the application
* @param repo the repository to apply
* @param preimage the tree to apply the diff to
* @param diff the diff to apply
* @param options the options for the apply (or null for defaults)
* @return 0 or an error code
*/
git_apply_to_tree :: (out: **git_index, repo: *git_repository, preimage: *git_tree, diff: *git_diff, options: *git_apply_options) -> s32 #foreign libgit2;

/** Possible application locations for git_apply */
git_apply_location_t :: enum s32 {
    WORKDIR :: 0;

    INDEX   :: 1;

    BOTH    :: 2;
}

/**
* Apply a `git_diff` to the given repository, making changes directly
* in the working directory, the index, or both.
*
* @param repo the repository to apply to
* @param diff the diff to apply
* @param location the location to apply (workdir, index or both)
* @param options the options for the apply (or null for defaults)
* @return 0 or an error code
*/
git_apply :: (repo: *git_repository, diff: *git_diff, location: git_apply_location_t, options: *git_apply_options) -> s32 #foreign libgit2;

/**
* Possible states for an attribute
*/
git_attr_value_t :: enum s32 {
    UNSPECIFIED :: 0;
    TRUE        :: 1;
    FALSE       :: 2;
    STRING      :: 3;
}

/**
* Return the value type for a given attribute.
*
* This can be either `TRUE`, `FALSE`, `UNSPECIFIED` (if the attribute
* was not set at all), or `VALUE`, if the attribute was set to an
* actual string.
*
* If the attribute has a `VALUE` string, it can be accessed normally
* as a NULL-terminated C string.
*
* @param attr The attribute
* @return the value type for the attribute
*/
git_attr_value :: (attr: *u8) -> git_attr_value_t #foreign libgit2;

/**
* An options structure for querying attributes.
*/
git_attr_options :: struct {
    version:        u32;

    /** A combination of GIT_ATTR_CHECK flags */
    flags:          u32;

    commit_id:      *git_oid;

    /**
    * The commit to load attributes from, when
    * `GIT_ATTR_CHECK_INCLUDE_COMMIT` is specified.
    */
    attr_commit_id: git_oid;
}

/**
* Look up the value of one git attribute for path.
*
* @param value_out Output of the value of the attribute.  Use the GIT_ATTR_...
*             macros to test for TRUE, FALSE, UNSPECIFIED, etc. or just
*             use the string value for attributes set to a value.  You
*             should NOT modify or free this value.
* @param repo The repository containing the path.
* @param flags A combination of GIT_ATTR_CHECK... flags.
* @param path The path to check for attributes.  Relative paths are
*             interpreted relative to the repo root.  The file does
*             not have to exist, but if it does not, then it will be
*             treated as a plain file (not a directory).
* @param name The name of the attribute to look up.
* @return 0 or an error code.
*/
git_attr_get :: (value_out: **u8, repo: *git_repository, flags: u32, path: *u8, name: *u8) -> s32 #foreign libgit2;

/**
* Look up the value of one git attribute for path with extended options.
*
* @param value_out Output of the value of the attribute.  Use the GIT_ATTR_...
*             macros to test for TRUE, FALSE, UNSPECIFIED, etc. or just
*             use the string value for attributes set to a value.  You
*             should NOT modify or free this value.
* @param repo The repository containing the path.
* @param opts The `git_attr_options` to use when querying these attributes.
* @param path The path to check for attributes.  Relative paths are
*             interpreted relative to the repo root.  The file does
*             not have to exist, but if it does not, then it will be
*             treated as a plain file (not a directory).
* @param name The name of the attribute to look up.
* @return 0 or an error code.
*/
git_attr_get_ext :: (value_out: **u8, repo: *git_repository, opts: *git_attr_options, path: *u8, name: *u8) -> s32 #foreign libgit2;

/**
* Look up a list of git attributes for path.
*
* Use this if you have a known list of attributes that you want to
* look up in a single call.  This is somewhat more efficient than
* calling `git_attr_get()` multiple times.
*
* For example, you might write:
*
*     const char *attrs[] = { "crlf", "diff", "foo" };
*     const char **values[3];
*     git_attr_get_many(values, repo, 0, "my/fun/file.c", 3, attrs);
*
* Then you could loop through the 3 values to get the settings for
* the three attributes you asked about.
*
* @param values_out An array of num_attr entries that will have string
*             pointers written into it for the values of the attributes.
*             You should not modify or free the values that are written
*             into this array (although of course, you should free the
*             array itself if you allocated it).
* @param repo The repository containing the path.
* @param flags A combination of GIT_ATTR_CHECK... flags.
* @param path The path inside the repo to check attributes.  This
*             does not have to exist, but if it does not, then
*             it will be treated as a plain file (i.e. not a directory).
* @param num_attr The number of attributes being looked up
* @param names An array of num_attr strings containing attribute names.
* @return 0 or an error code.
*/
git_attr_get_many :: (values_out: **u8, repo: *git_repository, flags: u32, path: *u8, num_attr: u64, names: **u8) -> s32 #foreign libgit2;

/**
* Look up a list of git attributes for path with extended options.
*
* @param values_out An array of num_attr entries that will have string
*             pointers written into it for the values of the attributes.
*             You should not modify or free the values that are written
*             into this array (although of course, you should free the
*             array itself if you allocated it).
* @param repo The repository containing the path.
* @param opts The `git_attr_options` to use when querying these attributes.
* @param path The path inside the repo to check attributes.  This
*             does not have to exist, but if it does not, then
*             it will be treated as a plain file (i.e. not a directory).
* @param num_attr The number of attributes being looked up
* @param names An array of num_attr strings containing attribute names.
* @return 0 or an error code.
*/
git_attr_get_many_ext :: (values_out: **u8, repo: *git_repository, opts: *git_attr_options, path: *u8, num_attr: u64, names: **u8) -> s32 #foreign libgit2;

/**
* The callback used with git_attr_foreach.
*
* This callback will be invoked only once per attribute name, even if there
* are multiple rules for a given file. The highest priority rule will be
* used.
*
* @see git_attr_foreach.
*
* @param name The attribute name.
* @param value The attribute value. May be NULL if the attribute is explicitly
*              set to UNSPECIFIED using the '!' sign.
* @param payload A user-specified pointer.
* @return 0 to continue looping, non-zero to stop. This value will be returned
*         from git_attr_foreach.
*/
git_attr_foreach_cb :: #type (name: *u8, value: *u8, payload: *void) -> s32 #c_call;

/**
* Loop over all the git attributes for a path.
*
* @param repo The repository containing the path.
* @param flags A combination of GIT_ATTR_CHECK... flags.
* @param path Path inside the repo to check attributes.  This does not have
*             to exist, but if it does not, then it will be treated as a
*             plain file (i.e. not a directory).
* @param callback Function to invoke on each attribute name and value.
*                 See git_attr_foreach_cb.
* @param payload Passed on as extra parameter to callback function.
* @return 0 on success, non-zero callback return value, or error code
*/
git_attr_foreach :: (repo: *git_repository, flags: u32, path: *u8, callback: git_attr_foreach_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Loop over all the git attributes for a path with extended options.
*
* @param repo The repository containing the path.
* @param opts The `git_attr_options` to use when querying these attributes.
* @param path Path inside the repo to check attributes.  This does not have
*             to exist, but if it does not, then it will be treated as a
*             plain file (i.e. not a directory).
* @param callback Function to invoke on each attribute name and value.
*                 See git_attr_foreach_cb.
* @param payload Passed on as extra parameter to callback function.
* @return 0 on success, non-zero callback return value, or error code
*/
git_attr_foreach_ext :: (repo: *git_repository, opts: *git_attr_options, path: *u8, callback: git_attr_foreach_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Flush the gitattributes cache.
*
* Call this if you have reason to believe that the attributes files on
* disk no longer match the cached contents of memory.  This will cause
* the attributes files to be reloaded the next time that an attribute
* access function is called.
*
* @param repo The repository containing the gitattributes cache
* @return 0 on success, or an error code
*/
git_attr_cache_flush :: (repo: *git_repository) -> s32 #foreign libgit2;

/**
* Add a macro definition.
*
* Macros will automatically be loaded from the top level `.gitattributes`
* file of the repository (plus the built-in "binary" macro).  This
* function allows you to add others.  For example, to add the default
* macro, you would call:
*
*     git_attr_add_macro(repo, "binary", "-diff -crlf");
*
* @param repo The repository to add the macro in.
* @param name The name of the macro.
* @param values The value for the macro.
* @return 0 or an error code.
*/
git_attr_add_macro :: (repo: *git_repository, name: *u8, values: *u8) -> s32 #foreign libgit2;

/**
* Lookup a blob object from a repository.
*
* @param[out] blob pointer to the looked up blob
* @param repo the repo to use when locating the blob.
* @param id identity of the blob to locate.
* @return 0 or an error code
*/
git_blob_lookup :: (blob: **git_blob, repo: *git_repository, id: *git_oid) -> s32 #foreign libgit2;

/**
* Lookup a blob object from a repository,
* given a prefix of its identifier (short id).
*
* @see git_object_lookup_prefix
*
* @param[out] blob pointer to the looked up blob
* @param repo the repo to use when locating the blob.
* @param id identity of the blob to locate.
* @param len the length of the short identifier
* @return 0 or an error code
*/
git_blob_lookup_prefix :: (blob: **git_blob, repo: *git_repository, id: *git_oid, len: u64) -> s32 #foreign libgit2;

/**
* Close an open blob
*
* This is a wrapper around git_object_free()
*
* IMPORTANT:
* It *is* necessary to call this method when you stop
* using a blob. Failure to do so will cause a memory leak.
*
* @param blob the blob to close
*/
git_blob_free :: (blob: *git_blob) -> void #foreign libgit2;

/**
* Get the id of a blob.
*
* @param blob a previously loaded blob.
* @return SHA1 hash for this blob.
*/
git_blob_id :: (blob: *git_blob) -> *git_oid #foreign libgit2;

/**
* Get the repository that contains the blob.
*
* @param blob A previously loaded blob.
* @return Repository that contains this blob.
*/
git_blob_owner :: (blob: *git_blob) -> *git_repository #foreign libgit2;

/**
* Get a read-only buffer with the raw content of a blob.
*
* A pointer to the raw content of a blob is returned;
* this pointer is owned internally by the object and shall
* not be free'd. The pointer may be invalidated at a later
* time.
*
* @param blob pointer to the blob
* @return @type `unsigned char *` the pointer, or NULL on error
*/
git_blob_rawcontent :: (blob: *git_blob) -> *void #foreign libgit2;

/**
* Get the size in bytes of the contents of a blob
*
* @param blob pointer to the blob
* @return size in bytes
*/
git_blob_rawsize :: (blob: *git_blob) -> git_object_size_t #foreign libgit2;

/**
* Flags to control the functionality of `git_blob_filter`.
*
* @flags
*/
git_blob_filter_flag_t :: enum s32 {
    CHECK_FOR_BINARY       :: 1;

    NO_SYSTEM_ATTRIBUTES   :: 2;

    ATTRIBUTES_FROM_HEAD   :: 4;

    ATTRIBUTES_FROM_COMMIT :: 8;
}

/**
* The options used when applying filter options to a file.
*
* Initialize with `GIT_BLOB_FILTER_OPTIONS_INIT`. Alternatively, you can
* use `git_blob_filter_options_init`.
*
* @options[version] GIT_BLOB_FILTER_OPTIONS_VERSION
* @options[init_macro] GIT_BLOB_FILTER_OPTIONS_INIT
* @options[init_function] git_blob_filter_options_init
*/
git_blob_filter_options :: struct {
    /** Version number of the options structure. */
    version:        s32;

    /**
    * Flags to control the filtering process, see `git_blob_filter_flag_t` above.
    *
    * @type[flags] git_blob_filter_flag_t
    */
    flags:          u32;

    /**
    * This value is unused and reserved for API compatibility.
    *
    * @deprecated this value should not be set
    */
    commit_id:      *git_oid;

    /**
    * The commit to load attributes from, when
    * `GIT_BLOB_FILTER_ATTRIBUTES_FROM_COMMIT` is specified.
    */
    attr_commit_id: git_oid;
}

/**
* Initialize git_blob_filter_options structure
*
* Initializes a `git_blob_filter_options` with default values. Equivalent
* to creating an instance with `GIT_BLOB_FILTER_OPTIONS_INIT`.
*
* @param opts The `git_blob_filter_options` struct to initialize.
* @param version The struct version; pass GIT_BLOB_FILTER_OPTIONS_VERSION
* @return Zero on success; -1 on failure.
*/
git_blob_filter_options_init :: (opts: *git_blob_filter_options, version: u32) -> s32 #foreign libgit2;

/**
* Get a buffer with the filtered content of a blob.
*
* This applies filters as if the blob was being checked out to the
* working directory under the specified filename.  This may apply
* CRLF filtering or other types of changes depending on the file
* attributes set for the blob and the content detected in it.
*
* The output is written into a `git_buf` which the caller must dispose
* when done (via `git_buf_dispose`).
*
* If no filters need to be applied, then the `out` buffer will just
* be populated with a pointer to the raw content of the blob.  In
* that case, be careful to *not* free the blob until done with the
* buffer or copy it into memory you own.
*
* @param out The git_buf to be filled in
* @param blob Pointer to the blob
* @param as_path Path used for file attribute lookups, etc.
* @param opts Options to use for filtering the blob
* @return @type[enum] git_error_code 0 on success or an error code
*/
git_blob_filter :: (out: *git_buf, blob: *git_blob, as_path: *u8, opts: *git_blob_filter_options) -> s32 #foreign libgit2;

/**
* Read a file from the working folder of a repository and write it
* to the object database.
*
* @param[out] id return the id of the written blob
* @param repo repository where the blob will be written.
*	this repository cannot be bare
* @param relative_path file from which the blob will be created,
*	relative to the repository's working dir
* @return 0 or an error code
*/
git_blob_create_from_workdir :: (id: *git_oid, repo: *git_repository, relative_path: *u8) -> s32 #foreign libgit2;

/**
* Read a file from the filesystem (not necessarily inside the
* working folder of the repository) and write it to the object
* database.
*
* @param[out] id return the id of the written blob
* @param repo repository where the blob will be written.
*	this repository can be bare or not
* @param path file from which the blob will be created
* @return 0 or an error code
*/
git_blob_create_from_disk :: (id: *git_oid, repo: *git_repository, path: *u8) -> s32 #foreign libgit2;

/**
* Create a stream to write a new blob into the object database.
*
* This function may need to buffer the data on disk and will in
* general not be the right choice if you know the size of the data
* to write. If you have data in memory, use
* `git_blob_create_from_buffer()`. If you do not, but know the size of
* the contents (and don't want/need to perform filtering), use
* `git_odb_open_wstream()`.
*
* Don't close this stream yourself but pass it to
* `git_blob_create_from_stream_commit()` to commit the write to the
* object db and get the object id.
*
* If the `hintpath` parameter is filled, it will be used to determine
* what git filters should be applied to the object before it is written
* to the object database.
*
* @param[out] out the stream into which to write
* @param repo Repository where the blob will be written.
*        This repository can be bare or not.
* @param hintpath If not NULL, will be used to select data filters
*        to apply onto the content of the blob to be created.
* @return 0 or error code
*/
git_blob_create_from_stream :: (out: **git_writestream, repo: *git_repository, hintpath: *u8) -> s32 #foreign libgit2;

/**
* Close the stream and finalize writing the blob to the object database.
*
* The stream will be closed and freed.
*
* @param[out] out the id of the new blob
* @param stream the stream to close
* @return 0 or an error code
*/
git_blob_create_from_stream_commit :: (out: *git_oid, stream: *git_writestream) -> s32 #foreign libgit2;

/**
* Write an in-memory buffer to the object database as a blob.
*
* @param[out] id return the id of the written blob
* @param repo repository where the blob will be written
* @param buffer data to be written into the blob
* @param len length of the data
* @return 0 or an error code
*/
git_blob_create_from_buffer :: (id: *git_oid, repo: *git_repository, buffer: *void, len: u64) -> s32 #foreign libgit2;

/**
* Determine if the blob content is most likely binary or not.
*
* The heuristic used to guess if a file is binary is taken from core git:
* Searching for NUL bytes and looking for a reasonable ratio of printable
* to non-printable characters among the first 8000 bytes.
*
* @param blob The blob which content should be analyzed
* @return @type bool 1 if the content of the blob is detected
* as binary; 0 otherwise.
*/
git_blob_is_binary :: (blob: *git_blob) -> s32 #foreign libgit2;

/**
* Determine if the given content is most certainly binary or not;
* this is the same mechanism used by `git_blob_is_binary` but only
* looking at raw data.
*
* @param data The blob data which content should be analyzed
* @param len The length of the data
* @return 1 if the content of the blob is detected
* as binary; 0 otherwise.
*/
git_blob_data_is_binary :: (data: *u8, len: u64) -> s32 #foreign libgit2;

/**
* Create an in-memory copy of a blob. The copy must be explicitly
* free'd or it will leak.
*
* @param[out] out Pointer to store the copy of the object
* @param source Original object to copy
* @return 0.
*/
git_blob_dup :: (out: **git_blob, source: *git_blob) -> s32 #foreign libgit2;

/**
* Flags for indicating option behavior for git_blame APIs.
*/
git_blame_flag_t :: enum s32 {
    NORMAL                          :: 0;

    TRACK_COPIES_SAME_FILE          :: 1;

    TRACK_COPIES_SAME_COMMIT_MOVES  :: 2;

    TRACK_COPIES_SAME_COMMIT_COPIES :: 4;

    TRACK_COPIES_ANY_COMMIT_COPIES  :: 8;

    FIRST_PARENT                    :: 16;

    USE_MAILMAP                     :: 32;

    IGNORE_WHITESPACE               :: 64;
}

/**
* Blame options structure
*
* Initialize with `GIT_BLAME_OPTIONS_INIT`. Alternatively, you can
* use `git_blame_options_init`.
*
*/
git_blame_options :: struct {
    version:              u32;

    /** A combination of `git_blame_flag_t` */
    flags:                u32;

    /**
    * The lower bound on the number of alphanumeric characters that
    * must be detected as moving/copying within a file for it to
    * associate those lines with the parent commit. The default value
    * is 20.
    *
    * This value only takes effect if any of the `GIT_BLAME_TRACK_COPIES_*`
    * flags are specified.
    */
    min_match_characters: u16;

    /** The id of the newest commit to consider. The default is HEAD. */
    newest_commit:        git_oid;

    /**
    * The id of the oldest commit to consider.
    * The default is the first commit encountered with a NULL parent.
    */
    oldest_commit:        git_oid;

    /**
    * The first line in the file to blame.
    * The default is 1 (line numbers start with 1).
    */
    min_line:             u64;

    /**
    * The last line in the file to blame.
    * The default is the last line of the file.
    */
    max_line:             u64;
}

/**
* Initialize git_blame_options structure
*
* Initializes a `git_blame_options` with default values. Equivalent to creating
* an instance with GIT_BLAME_OPTIONS_INIT.
*
* @param opts The `git_blame_options` struct to initialize.
* @param version The struct version; pass `GIT_BLAME_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_blame_options_init :: (opts: *git_blame_options, version: u32) -> s32 #foreign libgit2;

/**
* Structure that represents a blame hunk.
*/
git_blame_hunk :: struct {
    /**
    * The number of lines in this hunk.
    */
    lines_in_hunk:           u64;

    /**
    * The OID of the commit where this line was last changed.
    */
    final_commit_id:         git_oid;

    /**
    * The 1-based line number where this hunk begins, in the final version
    * of the file.
    */
    final_start_line_number: u64;

    /**
    * The author of `final_commit_id`. If `GIT_BLAME_USE_MAILMAP` has been
    * specified, it will contain the canonical real name and email address.
    */
    final_signature:         *git_signature;

    /**
    * The committer of `final_commit_id`. If `GIT_BLAME_USE_MAILMAP` has
    * been specified, it will contain the canonical real name and email
    * address.
    */
    final_committer:         *git_signature;

    /**
    * The OID of the commit where this hunk was found.
    * This will usually be the same as `final_commit_id`, except when
    * `GIT_BLAME_TRACK_COPIES_ANY_COMMIT_COPIES` has been specified.
    */
    orig_commit_id:          git_oid;

    /**
    * The path to the file where this hunk originated, as of the commit
    * specified by `orig_commit_id`.
    */
    orig_path:               *u8;

    /**
    * The 1-based line number where this hunk begins in the file named by
    * `orig_path` in the commit specified by `orig_commit_id`.
    */
    orig_start_line_number:  u64;

    /**
    * The author of `orig_commit_id`. If `GIT_BLAME_USE_MAILMAP` has been
    * specified, it will contain the canonical real name and email address.
    */
    orig_signature:          *git_signature;

    /**
    * The committer of `orig_commit_id`. If `GIT_BLAME_USE_MAILMAP` has
    * been specified, it will contain the canonical real name and email
    * address.
    */
    orig_committer:          *git_signature;

    /*
    * The summary of the commit.
    */
    summary:                 *u8;

    /**
    * The 1 iff the hunk has been tracked to a boundary commit (the root,
    * or the commit specified in git_blame_options.oldest_commit)
    */
    boundary:                u8;
}

/**
* Structure that represents a line in a blamed file.
*/
git_blame_line :: struct {
    ptr: *u8;
    len: u64;
}

git_blame :: struct {}

/**
* Gets the number of lines that exist in the blame structure.
*
* @param blame The blame structure to query.
* @return The number of line.
*/
git_blame_linecount :: (blame: *git_blame) -> u64 #foreign libgit2;

/**
* Gets the number of hunks that exist in the blame structure.
*
* @param blame The blame structure to query.
* @return The number of hunks.
*/
git_blame_hunkcount :: (blame: *git_blame) -> u64 #foreign libgit2;

/**
* Gets the blame hunk at the given index.
*
* @param blame the blame structure to query
* @param index index of the hunk to retrieve
* @return the hunk at the given index, or NULL on error
*/
git_blame_hunk_byindex :: (blame: *git_blame, index: u64) -> *git_blame_hunk #foreign libgit2;

/**
* Gets the hunk that relates to the given line number in the newest
* commit.
*
* @param blame the blame structure to query
* @param lineno the (1-based) line number to find a hunk for
* @return the hunk that contains the given line, or NULL on error
*/
git_blame_hunk_byline :: (blame: *git_blame, lineno: u64) -> *git_blame_hunk #foreign libgit2;

/**
* Gets the information about the line in the blame.
*
* @param blame the blame structure to query
* @param idx the (1-based) line number
* @return the blamed line, or NULL on error
*/
git_blame_line_byindex :: (blame: *git_blame, idx: u64) -> *git_blame_line #foreign libgit2;

/**
* Gets the number of hunks that exist in the blame structure.
*
* @param blame The blame structure to query.
* @return The number of hunks.
*/
git_blame_get_hunk_count :: (blame: *git_blame) -> u32 #foreign libgit2;

/**
* Gets the blame hunk at the given index.
*
* @param blame the blame structure to query
* @param index index of the hunk to retrieve
* @return the hunk at the given index, or NULL on error
*/
git_blame_get_hunk_byindex :: (blame: *git_blame, index: u32) -> *git_blame_hunk #foreign libgit2;

/**
* Gets the hunk that relates to the given line number in the newest commit.
*
* @param blame the blame structure to query
* @param lineno the (1-based) line number to find a hunk for
* @return the hunk that contains the given line, or NULL on error
*/
git_blame_get_hunk_byline :: (blame: *git_blame, lineno: u64) -> *git_blame_hunk #foreign libgit2;

/**
* Get the blame for a single file in the repository.
*
* @param out pointer that will receive the blame object
* @param repo repository whose history is to be walked
* @param path path to file to consider
* @param options options for the blame operation or NULL
* @return 0 on success, or an error code
*/
git_blame_file :: (out: **git_blame, repo: *git_repository, path: *u8, options: *git_blame_options) -> s32 #foreign libgit2;

/**
* Get blame data for a file that has been modified in memory. The `blame`
* parameter is a pre-calculated blame for the in-odb history of the file.
* This means that once a file blame is completed (which can be expensive),
* updating the buffer blame is very fast.
*
* Lines that differ between the buffer and the committed version are
* marked as having a zero OID for their final_commit_id.
*
* @param out pointer that will receive the resulting blame data
* @param base cached blame from the history of the file (usually the output
*                  from git_blame_file)
* @param buffer the (possibly) modified contents of the file
* @param buffer_len number of valid bytes in the buffer
* @return 0 on success, or an error code. (use git_error_last for information
*         about the error)
*/
git_blame_buffer :: (out: **git_blame, base: *git_blame, buffer: *u8, buffer_len: u64) -> s32 #foreign libgit2;

/**
* Free memory allocated by git_blame_file or git_blame_buffer.
*
* @param blame the blame structure to free
*/
git_blame_free :: (blame: *git_blame) -> void #foreign libgit2;

/**
* Create a new branch pointing at a target commit
*
* A new direct reference will be created pointing to
* this target commit. If `force` is true and a reference
* already exists with the given name, it'll be replaced.
*
* The returned reference must be freed by the user.
*
* The branch name will be checked for validity.
* See `git_tag_create()` for rules about valid names.
*
* @param out Pointer where to store the underlying reference.
* @param repo the repository to create the branch in.
* @param branch_name Name for the branch; this name is
*   validated for consistency. It should also not conflict with
*   an already existing branch name.
* @param target Commit to which this branch should point. This object
*   must belong to the given `repo`.
* @param force Overwrite existing branch.
* @return 0, GIT_EINVALIDSPEC or an error code.
* A proper reference is written in the refs/heads namespace
* pointing to the provided target commit.
*/
git_branch_create :: (out: **git_reference, repo: *git_repository, branch_name: *u8, target: *git_commit, force: s32) -> s32 #foreign libgit2;

/**
* Create a new branch pointing at a target commit
*
* This behaves like `git_branch_create()` but takes an annotated
* commit, which lets you specify which extended sha syntax string was
* specified by a user, allowing for more exact reflog messages.
*
* @param ref_out Pointer where to store the underlying reference.
* @param repo the repository to create the branch in.
* @param branch_name Name for the branch; this name is
*   validated for consistency. It should also not conflict with
*   an already existing branch name.
* @param target Annotated commit to which this branch should point. This
*   object must belong to the given `repo`.
* @param force Overwrite existing branch.
* @return 0, GIT_EINVALIDSPEC or an error code.
*/
git_branch_create_from_annotated :: (ref_out: **git_reference, repo: *git_repository, branch_name: *u8, target: *git_annotated_commit, force: s32) -> s32 #foreign libgit2;

/**
* Delete an existing branch reference.
*
* Note that if the deletion succeeds, the reference object will not
* be valid anymore, and should be freed immediately by the user using
* `git_reference_free()`.
*
* @param branch A valid reference representing a branch
* @return 0 on success, or an error code.
*/
git_branch_delete :: (branch: *git_reference) -> s32 #foreign libgit2;

git_branch_iterator :: struct {}

/**
* Create an iterator which loops over the requested branches.
*
* @param out the iterator
* @param repo Repository where to find the branches.
* @param list_flags Filtering flags for the branch
* listing. Valid values are GIT_BRANCH_LOCAL, GIT_BRANCH_REMOTE
* or GIT_BRANCH_ALL.
*
* @return 0 on success  or an error code
*/
git_branch_iterator_new :: (out: **git_branch_iterator, repo: *git_repository, list_flags: git_branch_t) -> s32 #foreign libgit2;

/**
* Retrieve the next branch from the iterator
*
* @param out the reference
* @param out_type the type of branch (local or remote-tracking)
* @param iter the branch iterator
* @return 0 on success, GIT_ITEROVER if there are no more branches or an error code.
*/
git_branch_next :: (out: **git_reference, out_type: *git_branch_t, iter: *git_branch_iterator) -> s32 #foreign libgit2;

/**
* Free a branch iterator
*
* @param iter the iterator to free
*/
git_branch_iterator_free :: (iter: *git_branch_iterator) -> void #foreign libgit2;

/**
* Move/rename an existing local branch reference.
*
* The new branch name will be checked for validity.
* See `git_tag_create()` for rules about valid names.
*
* Note that if the move succeeds, the old reference object will not
* be valid anymore, and should be freed immediately by the user using
* `git_reference_free()`.
*
* @param out New reference object for the updated name.
*
* @param branch Current underlying reference of the branch.
*
* @param new_branch_name Target name of the branch once the move
* is performed; this name is validated for consistency.
*
* @param force Overwrite existing branch.
*
* @return 0 on success, GIT_EINVALIDSPEC or an error code.
*/
git_branch_move :: (out: **git_reference, branch: *git_reference, new_branch_name: *u8, force: s32) -> s32 #foreign libgit2;

/**
* Lookup a branch by its name in a repository.
*
* The generated reference must be freed by the user.
* The branch name will be checked for validity.
*
* @see git_tag_create for rules about valid names.
*
* @param out pointer to the looked-up branch reference
* @param repo the repository to look up the branch
* @param branch_name Name of the branch to be looked-up;
* this name is validated for consistency.
* @param branch_type Type of the considered branch. This should
* be valued with either GIT_BRANCH_LOCAL or GIT_BRANCH_REMOTE.
*
* @return 0 on success; GIT_ENOTFOUND when no matching branch
* exists, GIT_EINVALIDSPEC, otherwise an error code.
*/
git_branch_lookup :: (out: **git_reference, repo: *git_repository, branch_name: *u8, branch_type: git_branch_t) -> s32 #foreign libgit2;

/**
* Get the branch name
*
* Given a reference object, this will check that it really is a branch (ie.
* it lives under "refs/heads/" or "refs/remotes/"), and return the branch part
* of it.
*
* @param out Pointer to the abbreviated reference name.
*        Owned by ref, do not free.
*
* @param ref A reference object, ideally pointing to a branch
*
* @return 0 on success; GIT_EINVALID if the reference isn't either a local or
*         remote branch, otherwise an error code.
*/
git_branch_name :: (out: **u8, ref: *git_reference) -> s32 #foreign libgit2;

/**
* Get the upstream of a branch
*
* Given a reference, this will return a new reference object corresponding
* to its remote tracking branch. The reference must be a local branch.
*
* @see git_branch_upstream_name for details on the resolution.
*
* @param out Pointer where to store the retrieved reference.
* @param branch Current underlying reference of the branch.
*
* @return 0 on success; GIT_ENOTFOUND when no remote tracking
*         reference exists, otherwise an error code.
*/
git_branch_upstream :: (out: **git_reference, branch: *git_reference) -> s32 #foreign libgit2;

/**
* Set a branch's upstream branch
*
* This will update the configuration to set the branch named `branch_name` as the upstream of `branch`.
* Pass a NULL name to unset the upstream information.
*
* @note the actual tracking reference must have been already created for the
* operation to succeed.
*
* @param branch the branch to configure
* @param branch_name remote-tracking or local branch to set as upstream.
*
* @return @type git_error_t 0 on success; GIT_ENOTFOUND if there's no branch named `branch_name`
*         or an error code
*/
git_branch_set_upstream :: (branch: *git_reference, branch_name: *u8) -> s32 #foreign libgit2;

/**
* Get the upstream name of a branch
*
* Given a local branch, this will return its remote-tracking branch information,
* as a full reference name, ie. "feature/nice" would become
* "refs/remote/origin/feature/nice", depending on that branch's configuration.
*
* @param out the buffer into which the name will be written.
* @param repo the repository where the branches live.
* @param refname reference name of the local branch.
*
* @return 0 on success, GIT_ENOTFOUND when no remote tracking reference exists,
*         or an error code.
*/
git_branch_upstream_name :: (out: *git_buf, repo: *git_repository, refname: *u8) -> s32 #foreign libgit2;

/**
* Determine if HEAD points to the given branch
*
* @param branch A reference to a local branch.
*
* @return 1 if HEAD points at the branch, 0 if it isn't, or a negative value
* 		   as an error code.
*/
git_branch_is_head :: (branch: *git_reference) -> s32 #foreign libgit2;

/**
* Determine if any HEAD points to the current branch
*
* This will iterate over all known linked repositories (usually in the form of
* worktrees) and report whether any HEAD is pointing at the current branch.
*
* @param branch A reference to a local branch.
*
* @return 1 if branch is checked out, 0 if it isn't, an error code otherwise.
*/
git_branch_is_checked_out :: (branch: *git_reference) -> s32 #foreign libgit2;

/**
* Find the remote name of a remote-tracking branch
*
* This will return the name of the remote whose fetch refspec is matching
* the given branch. E.g. given a branch "refs/remotes/test/master", it will
* extract the "test" part. If refspecs from multiple remotes match,
* the function will return GIT_EAMBIGUOUS.
*
* @param out The buffer into which the name will be written.
* @param repo The repository where the branch lives.
* @param refname complete name of the remote tracking branch.
*
* @return 0 on success, GIT_ENOTFOUND when no matching remote was found,
*         GIT_EAMBIGUOUS when the branch maps to several remotes,
*         otherwise an error code.
*/
git_branch_remote_name :: (out: *git_buf, repo: *git_repository, refname: *u8) -> s32 #foreign libgit2;

/**
* Retrieve the upstream remote of a local branch
*
* This will return the currently configured "branch.*.remote" for a given
* branch. This branch must be local.
*
* @param buf the buffer into which to write the name
* @param repo the repository in which to look
* @param refname the full name of the branch
* @return 0 or an error code
*/
git_branch_upstream_remote :: (buf: *git_buf, repo: *git_repository, refname: *u8) -> s32 #foreign libgit2;

/**
* Retrieve the upstream merge of a local branch
*
* This will return the currently configured "branch.*.merge" for a given
* branch. This branch must be local.
*
* @param buf the buffer into which to write the name
* @param repo the repository in which to look
* @param refname the full name of the branch
* @return 0 or an error code
*/
git_branch_upstream_merge :: (buf: *git_buf, repo: *git_repository, refname: *u8) -> s32 #foreign libgit2;

/**
* Determine whether a branch name is valid, meaning that (when prefixed
* with `refs/heads/`) that it is a valid reference name, and that any
* additional branch name restrictions are imposed (eg, it cannot start
* with a `-`).
*
* @param valid output pointer to set with validity of given branch name
* @param name a branch name to test
* @return 0 on success or an error code
*/
git_branch_name_is_valid :: (valid: *s32, name: *u8) -> s32 #foreign libgit2;

/**
* Type of host certificate structure that is passed to the check callback
*/
git_cert_t :: enum s32 {
    NONE            :: 0;

    X509            :: 1;

    HOSTKEY_LIBSSH2 :: 2;

    STRARRAY        :: 3;
}

/**
* Parent type for `git_cert_hostkey` and `git_cert_x509`.
*/
git_cert :: struct {
    /**
    * Type of certificate. A `GIT_CERT_` value.
    */
    cert_type: git_cert_t;
}

/**
* Callback for the user's custom certificate checks.
*
* @param cert The host certificate
* @param valid Whether the libgit2 checks (OpenSSL or WinHTTP) think
* this certificate is valid
* @param host Hostname of the host libgit2 connected to
* @param payload Payload provided by the caller
* @return 0 to proceed with the connection, < 0 to fail the connection
*         or > 0 to indicate that the callback refused to act and that
*         the existing validity determination should be honored
*/
git_transport_certificate_check_cb :: #type (cert: *git_cert, valid: s32, host: *u8, payload: *void) -> s32 #c_call;

/**
* Type of SSH host fingerprint
*/
git_cert_ssh_t :: enum s32 {
    MD5    :: 1;

    SHA1   :: 2;

    SHA256 :: 4;

    RAW    :: 8;
}

git_cert_ssh_raw_type_t :: enum s32 {
    UNKNOWN       :: 0;

    RSA           :: 1;

    DSS           :: 2;

    KEY_ECDSA_256 :: 3;

    KEY_ECDSA_384 :: 4;

    KEY_ECDSA_521 :: 5;

    KEY_ED25519   :: 6;
}

/**
* Hostkey information taken from libssh2
*/
git_cert_hostkey :: struct {
    parent:      git_cert; /**< The parent cert */

    /**
    * A bitmask containing the available fields.
    */
    type:        git_cert_ssh_t;

    /**
    * Hostkey hash. If `type` has `GIT_CERT_SSH_MD5` set, this will
    * have the MD5 hash of the hostkey.
    */
    hash_md5:    [16] u8;

    /**
    * Hostkey hash. If `type` has `GIT_CERT_SSH_SHA1` set, this will
    * have the SHA-1 hash of the hostkey.
    */
    hash_sha1:   [20] u8;

    /**
    * Hostkey hash. If `type` has `GIT_CERT_SSH_SHA256` set, this will
    * have the SHA-256 hash of the hostkey.
    */
    hash_sha256: [32] u8;

    /**
    * Raw hostkey type. If `type` has `GIT_CERT_SSH_RAW` set, this will
    * have the type of the raw hostkey.
    */
    raw_type:    git_cert_ssh_raw_type_t;

    /**
    * Pointer to the raw hostkey. If `type` has `GIT_CERT_SSH_RAW` set,
    * this will have the raw contents of the hostkey.
    */
    hostkey:     *u8;

    /**
    * Raw hostkey length. If `type` has `GIT_CERT_SSH_RAW` set, this will
    * have the length of the raw contents of the hostkey.
    */
    hostkey_len: u64;
}

/**
* X.509 certificate information
*/
git_cert_x509 :: struct {
    parent: git_cert; /**< The parent cert */

    /**
    * Pointer to the X.509 certificate data
    */
    data:   *void;

    /**
    * Length of the memory block pointed to by `data`.
    */
    len:    u64;
}

/**
* Checkout behavior flags
*
* In libgit2, checkout is used to update the working directory and index
* to match a target tree.  Unlike git checkout, it does not move the HEAD
* commit for you - use `git_repository_set_head` or the like to do that.
*
* Checkout looks at (up to) four things: the "target" tree you want to
* check out, the "baseline" tree of what was checked out previously, the
* working directory for actual files, and the index for staged changes.
*
* You give checkout one of two strategies for update:
*
* - `GIT_CHECKOUT_SAFE` is the default, and similar to git's default,
*   which will make modifications that will not lose changes in the
*   working directory.
*
*                         |  target == baseline   |  target != baseline  |
*    ---------------------|-----------------------|----------------------|
*     workdir == baseline |       no action       |  create, update, or  |
*                         |                       |     delete file      |
*    ---------------------|-----------------------|----------------------|
*     workdir exists and  |       no action       |   conflict (notify   |
*       is != baseline    | notify dirty MODIFIED | and cancel checkout) |
*    ---------------------|-----------------------|----------------------|
*      workdir missing,   | notify dirty DELETED  |     create file      |
*      baseline present   |                       |                      |
*    ---------------------|-----------------------|----------------------|
*
* - `GIT_CHECKOUT_FORCE` will take any action to make the working
*   directory match the target (including potentially discarding
*   modified files).
*
* To emulate `git checkout`, use `GIT_CHECKOUT_SAFE` with a checkout
* notification callback (see below) that displays information about dirty
* files.  The default behavior will cancel checkout on conflicts.
*
* To emulate `git checkout-index`, use `GIT_CHECKOUT_SAFE` with a
* notification callback that cancels the operation if a dirty-but-existing
* file is found in the working directory.  This core git command isn't
* quite "force" but is sensitive about some types of changes.
*
* To emulate `git checkout -f`, use `GIT_CHECKOUT_FORCE`.
*
*
* There are some additional flags to modify the behavior of checkout:
*
* - `GIT_CHECKOUT_DRY_RUN` is a dry-run strategy that checks for conflicts,
*   etc., but doesn't make any actual changes.
*
* - GIT_CHECKOUT_ALLOW_CONFLICTS makes SAFE mode apply safe file updates
*   even if there are conflicts (instead of cancelling the checkout).
*
* - GIT_CHECKOUT_REMOVE_UNTRACKED means remove untracked files (i.e. not
*   in target, baseline, or index, and not ignored) from the working dir.
*
* - GIT_CHECKOUT_REMOVE_IGNORED means remove ignored files (that are also
*   untracked) from the working directory as well.
*
* - GIT_CHECKOUT_UPDATE_ONLY means to only update the content of files that
*   already exist.  Files will not be created nor deleted.  This just skips
*   applying adds, deletes, and typechanges.
*
* - GIT_CHECKOUT_DONT_UPDATE_INDEX prevents checkout from writing the
*   updated files' information to the index.
*
* - Normally, checkout will reload the index and git attributes from disk
*   before any operations.  GIT_CHECKOUT_NO_REFRESH prevents this reload.
*
* - Unmerged index entries are conflicts.  GIT_CHECKOUT_SKIP_UNMERGED skips
*   files with unmerged index entries instead.  GIT_CHECKOUT_USE_OURS and
*   GIT_CHECKOUT_USE_THEIRS to proceed with the checkout using either the
*   stage 2 ("ours") or stage 3 ("theirs") version of files in the index.
*
* - GIT_CHECKOUT_DONT_OVERWRITE_IGNORED prevents ignored files from being
*   overwritten.  Normally, files that are ignored in the working directory
*   are not considered "precious" and may be overwritten if the checkout
*   target contains that file.
*
* - GIT_CHECKOUT_DONT_REMOVE_EXISTING prevents checkout from removing
*   files or folders that fold to the same name on case insensitive
*   filesystems.  This can cause files to retain their existing names
*   and write through existing symbolic links.
*
* @flags
*/
git_checkout_strategy_t :: enum s32 {
    SAFE                         :: 0;

    FORCE                        :: 2;

    RECREATE_MISSING             :: 4;

    ALLOW_CONFLICTS              :: 16;

    REMOVE_UNTRACKED             :: 32;

    REMOVE_IGNORED               :: 64;

    UPDATE_ONLY                  :: 128;

    DONT_UPDATE_INDEX            :: 256;

    NO_REFRESH                   :: 512;

    SKIP_UNMERGED                :: 1024;

    USE_OURS                     :: 2048;

    USE_THEIRS                   :: 4096;

    DISABLE_PATHSPEC_MATCH       :: 8192;

    SKIP_LOCKED_DIRECTORIES      :: 262144;

    DONT_OVERWRITE_IGNORED       :: 524288;

    CONFLICT_STYLE_MERGE         :: 1048576;

    CONFLICT_STYLE_DIFF3         :: 2097152;

    DONT_REMOVE_EXISTING         :: 4194304;

    DONT_WRITE_INDEX             :: 8388608;

    DRY_RUN                      :: 16777216;

    CONFLICT_STYLE_ZDIFF3        :: 33554432;

    NONE                         :: 1073741824;

    UPDATE_SUBMODULES            :: 65536;

    UPDATE_SUBMODULES_IF_CHANGED :: 131072;
}

/**
* Checkout notification flags
*
* Checkout will invoke an options notification callback (`notify_cb`) for
* certain cases - you pick which ones via `notify_flags`:
*
* Returning a non-zero value from this callback will cancel the checkout.
* The non-zero return value will be propagated back and returned by the
* git_checkout_... call.
*
* Notification callbacks are made prior to modifying any files on disk,
* so canceling on any notification will still happen prior to any files
* being modified.
*
* @flags
*/
git_checkout_notify_t :: enum s32 {
    NONE      :: 0;

    CONFLICT  :: 1;

    DIRTY     :: 2;

    UPDATED   :: 4;

    UNTRACKED :: 8;

    IGNORED   :: 16;

    ALL       :: 65535;
}

/** Checkout performance-reporting structure */
git_checkout_perfdata :: struct {
    mkdir_calls: u64;
    stat_calls:  u64;
    chmod_calls: u64;
}

/**
* Checkout notification callback function.
*
* @param why the notification reason
* @param path the path to the file being checked out
* @param baseline the baseline's diff file information
* @param target the checkout target diff file information
* @param workdir the working directory diff file information
* @param payload the user-supplied callback payload
* @return 0 on success, or an error code
*/
git_checkout_notify_cb :: #type (why: git_checkout_notify_t, path: *u8, baseline: *git_diff_file, target: *git_diff_file, workdir: *git_diff_file, payload: *void) -> s32 #c_call;

/**
* Checkout progress notification function.
*
* @param path the path to the file being checked out
* @param completed_steps number of checkout steps completed
* @param total_steps number of total steps in the checkout process
* @param payload the user-supplied callback payload
*/
git_checkout_progress_cb :: #type (path: *u8, completed_steps: u64, total_steps: u64, payload: *void) -> void #c_call;

/**
* Checkout performance data reporting function.
*
* @param perfdata the performance data for the checkout
* @param payload the user-supplied callback payload
*/
git_checkout_perfdata_cb :: #type (perfdata: *git_checkout_perfdata, payload: *void) -> void #c_call;

/**
* Checkout options structure
*
* Initialize with `GIT_CHECKOUT_OPTIONS_INIT`. Alternatively, you can
* use `git_checkout_options_init`.
*
* @options[version] GIT_CHECKOUT_OPTIONS_VERSION
* @options[init_macro] GIT_CHECKOUT_OPTIONS_INIT
* @options[init_function] git_checkout_options_init
*/
git_checkout_options :: struct {
    version:           u32; /**< The version */

    checkout_strategy: u32; /**< default will be a safe checkout */

    disable_filters:   s32; /**< don't apply filters like CRLF conversion */
    dir_mode:          u32; /**< default is 0755 */
    file_mode:         u32; /**< default is 0644 or 0755 as dictated by blob */
    file_open_flags:   s32; /**< default is O_CREAT | O_TRUNC | O_WRONLY */

    /**
    * Checkout notification flags specify what operations the notify
    * callback is invoked for.
    *
    * @type[flags] git_checkout_notify_t
    */
    notify_flags:      u32;

    /**
    * Optional callback to get notifications on specific file states.
    * @see git_checkout_notify_t
    */
    notify_cb:         git_checkout_notify_cb;

    /** Payload passed to notify_cb */
    notify_payload:    *void;

    /** Optional callback to notify the consumer of checkout progress. */
    progress_cb:       git_checkout_progress_cb;

    /** Payload passed to progress_cb */
    progress_payload:  *void;

    /**
    * A list of wildmatch patterns or paths.
    *
    * By default, all paths are processed. If you pass an array of wildmatch
    * patterns, those will be used to filter which paths should be taken into
    * account.
    *
    * Use GIT_CHECKOUT_DISABLE_PATHSPEC_MATCH to treat as a simple list.
    */
    paths:             git_strarray;

    /**
    * The expected content of the working directory; defaults to HEAD.
    *
    * If the working directory does not match this baseline information,
    * that will produce a checkout conflict.
    */
    baseline:          *git_tree;

    /**
    * Like `baseline` above, though expressed as an index.  This
    * option overrides `baseline`.
    */
    baseline_index:    *git_index;

    target_directory:  *u8; /**< alternative checkout path to workdir */

    ancestor_label:    *u8; /**< the name of the common ancestor side of conflicts */
    our_label:         *u8; /**< the name of the "our" side of conflicts */
    their_label:       *u8; /**< the name of the "their" side of conflicts */

    /** Optional callback to notify the consumer of performance data. */
    perfdata_cb:       git_checkout_perfdata_cb;

    /** Payload passed to perfdata_cb */
    perfdata_payload:  *void;
}

/**
* Initialize git_checkout_options structure
*
* Initializes a `git_checkout_options` with default values. Equivalent to creating
* an instance with GIT_CHECKOUT_OPTIONS_INIT.
*
* @param opts The `git_checkout_options` struct to initialize.
* @param version The struct version; pass `GIT_CHECKOUT_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_checkout_options_init :: (opts: *git_checkout_options, version: u32) -> s32 #foreign libgit2;

/**
* Updates files in the index and the working tree to match the content of
* the commit pointed at by HEAD.
*
* Note that this is _not_ the correct mechanism used to switch branches;
* do not change your `HEAD` and then call this method, that would leave
* you with checkout conflicts since your working directory would then
* appear to be dirty.  Instead, checkout the target of the branch and
* then update `HEAD` using `git_repository_set_head` to point to the
* branch you checked out.
*
* @param repo repository to check out (must be non-bare)
* @param opts specifies checkout options (may be NULL)
* @return 0 on success, GIT_EUNBORNBRANCH if HEAD points to a non
*         existing branch, non-zero value returned by `notify_cb`, or
*         other error code < 0 (use git_error_last for error details)
*/
git_checkout_head :: (repo: *git_repository, opts: *git_checkout_options) -> s32 #foreign libgit2;

/**
* Updates files in the working tree to match the content of the index.
*
* @param repo repository into which to check out (must be non-bare)
* @param index index to be checked out (or NULL to use repository index)
* @param opts specifies checkout options (may be NULL)
* @return 0 on success, non-zero return value from `notify_cb`, or error
*         code < 0 (use git_error_last for error details)
*/
git_checkout_index :: (repo: *git_repository, index: *git_index, opts: *git_checkout_options) -> s32 #foreign libgit2;

/**
* Updates files in the index and working tree to match the content of the
* tree pointed at by the treeish.
*
* @param repo repository to check out (must be non-bare)
* @param treeish a commit, tag or tree which content will be used to update
* the working directory (or NULL to use HEAD)
* @param opts specifies checkout options (may be NULL)
* @return 0 on success, non-zero return value from `notify_cb`, or error
*         code < 0 (use git_error_last for error details)
*/
git_checkout_tree :: (repo: *git_repository, treeish: *git_object, opts: *git_checkout_options) -> s32 #foreign libgit2;

/** Time structure used in a git index entry */
git_index_time :: struct {
    seconds:     s32;

    /* nsec should not be stored as time_t compatible */
    nanoseconds: u32;
}

/**
* In-memory representation of a file entry in the index.
*
* This is a public structure that represents a file entry in the index.
* The meaning of the fields corresponds to core Git's documentation (in
* "Documentation/gitformat-index.adoc").
*
* The `flags` field consists of a number of bit fields which can be
* accessed via the first set of `GIT_INDEX_ENTRY_...` bitmasks below.
* These flags are all read from and persisted to disk.
*
* The `flags_extended` field also has a number of bit fields which can be
* accessed via the later `GIT_INDEX_ENTRY_...` bitmasks below.  Some of
* these flags are read from and written to disk, but some are set aside
* for in-memory only reference.
*
* Note that the time and size fields are truncated to 32 bits. This
* is enough to detect changes, which is enough for the index to
* function as a cache, but it should not be taken as an authoritative
* source for that data.
*/
git_index_entry :: struct {
    ctime:          git_index_time;
    mtime:          git_index_time;

    dev:            u32;
    ino:            u32;
    mode:           u32;
    uid:            u32;
    gid:            u32;
    file_size:      u32;

    id:             git_oid;

    flags:          u16;
    flags_extended: u16;

    path:           *u8;
}

/**
* Flags for index entries
*/
git_index_entry_flag_t :: enum s32 {
    EXTENDED :: 16384;
    VALID    :: 32768;
}

/**
* Bitmasks for on-disk fields of `git_index_entry`'s `flags_extended`
*
* In memory, the `flags_extended` fields are divided into two parts: the
* fields that are read from and written to disk, and other fields that
* in-memory only and used by libgit2.  Only the flags in
* `GIT_INDEX_ENTRY_EXTENDED_FLAGS` will get saved on-disk.
*
* Thee first three bitmasks match the three fields in the
* `git_index_entry` `flags_extended` value that belong on disk.  You
* can use them to interpret the data in the `flags_extended`.
*
* The rest of the bitmasks match the other fields in the `git_index_entry`
* `flags_extended` value that are only used in-memory by libgit2.
* You can use them to interpret the data in the `flags_extended`.
*
*/
git_index_entry_extended_flag_t :: enum s32 {
    INTENT_TO_ADD  :: 8192;
    SKIP_WORKTREE  :: 16384;

    EXTENDED_FLAGS :: 24576;

    UPTODATE       :: 4;
}

/** Capabilities of system that affect index actions. */
git_index_capability_t :: enum s32 {
    IGNORE_CASE :: 1;
    NO_FILEMODE :: 2;
    NO_SYMLINKS :: 4;
    FROM_OWNER  :: -1;
}

/**
* Callback for APIs that add/remove/update files matching pathspec
*
* @param path the path
* @param matched_pathspec the given pathspec
* @param payload the user-specified payload
* @return 0 to continue with the index operation, positive number to         skip this file for the index operation, negative number on failure
*/
git_index_matched_path_cb :: #type (path: *u8, matched_pathspec: *u8, payload: *void) -> s32 #c_call;

/** Flags for APIs that add files matching pathspec */
git_index_add_option_t :: enum s32 {
    DEFAULT                :: 0;
    FORCE                  :: 1;
    DISABLE_PATHSPEC_MATCH :: 2;
    CHECK_PATHSPEC         :: 4;
}

/** Git index stage states */
git_index_stage_t :: enum s32 {
    ANY      :: -1;

    NORMAL   :: 0;

    ANCESTOR :: 1;

    OURS     :: 2;

    THEIRS   :: 3;
}

/**
* Create a new bare Git index object as a memory representation
* of the Git index file in 'index_path', without a repository
* to back it.
*
* Since there is no ODB or working directory behind this index,
* any Index methods which rely on these (e.g. index_add_bypath)
* will fail with the GIT_ERROR error code.
*
* If you need to access the index of an actual repository,
* use the `git_repository_index` wrapper.
*
* The index must be freed once it's no longer in use.
*
* @param index_out the pointer for the new index
* @param index_path the path to the index file in disk
* @return 0 or an error code
*/
git_index_open :: (index_out: **git_index, index_path: *u8) -> s32 #foreign libgit2;

/**
* Create an in-memory index object.
*
* This index object cannot be read/written to the filesystem,
* but may be used to perform in-memory index operations.
*
* The index must be freed once it's no longer in use.
*
* @param index_out the pointer for the new index
* @return 0 or an error code
*/
git_index_new :: (index_out: **git_index) -> s32 #foreign libgit2;

/**
* Free an existing index object.
*
* @param index an existing index object
*/
git_index_free :: (index: *git_index) -> void #foreign libgit2;

/**
* Get the repository this index relates to
*
* @param index The index
* @return A pointer to the repository
*/
git_index_owner :: (index: *git_index) -> *git_repository #foreign libgit2;

/**
* Read index capabilities flags.
*
* @param index An existing index object
* @return A combination of GIT_INDEX_CAPABILITY values
*/
git_index_caps :: (index: *git_index) -> s32 #foreign libgit2;

/**
* Set index capabilities flags.
*
* If you pass `GIT_INDEX_CAPABILITY_FROM_OWNER` for the caps, then
* capabilities will be read from the config of the owner object,
* looking at `core.ignorecase`, `core.filemode`, `core.symlinks`.
*
* @param index An existing index object
* @param caps A combination of GIT_INDEX_CAPABILITY values
* @return 0 on success, -1 on failure
*/
git_index_set_caps :: (index: *git_index, caps: s32) -> s32 #foreign libgit2;

/**
* Get index on-disk version.
*
* Valid return values are 2, 3, or 4.  If 3 is returned, an index
* with version 2 may be written instead, if the extension data in
* version 3 is not necessary.
*
* @param index An existing index object
* @return the index version
*/
git_index_version :: (index: *git_index) -> u32 #foreign libgit2;

/**
* Set index on-disk version.
*
* Valid values are 2, 3, or 4.  If 2 is given, git_index_write may
* write an index with version 3 instead, if necessary to accurately
* represent the index.
*
* @param index An existing index object
* @param version The new version number
* @return 0 on success, -1 on failure
*/
git_index_set_version :: (index: *git_index, version: u32) -> s32 #foreign libgit2;

/**
* Update the contents of an existing index object in memory by reading
* from the hard disk.
*
* If `force` is true, this performs a "hard" read that discards in-memory
* changes and always reloads the on-disk index data.  If there is no
* on-disk version, the index will be cleared.
*
* If `force` is false, this does a "soft" read that reloads the index
* data from disk only if it has changed since the last time it was
* loaded.  Purely in-memory index data will be untouched.  Be aware: if
* there are changes on disk, unwritten in-memory changes are discarded.
*
* @param index an existing index object
* @param force if true, always reload, vs. only read if file has changed
* @return 0 or an error code
*/
git_index_read :: (index: *git_index, force: s32) -> s32 #foreign libgit2;

/**
* Write an existing index object from memory back to disk
* using an atomic file lock.
*
* @param index an existing index object
* @return 0 or an error code
*/
git_index_write :: (index: *git_index) -> s32 #foreign libgit2;

/**
* Get the full path to the index file on disk.
*
* @param index an existing index object
* @return path to index file or NULL for in-memory index
*/
git_index_path :: (index: *git_index) -> *u8 #foreign libgit2;

/**
* Get the checksum of the index
*
* This checksum is the SHA-1 hash over the index file (except the
* last 20 bytes which are the checksum itself). In cases where the
* index does not exist on-disk, it will be zeroed out.
*
* @deprecated this function is deprecated with no replacement
* @param index an existing index object
* @return a pointer to the checksum of the index
*/
git_index_checksum :: (index: *git_index) -> *git_oid #foreign libgit2;

/**
* Read a tree into the index file with stats
*
* The current index contents will be replaced by the specified tree.
*
* @param index an existing index object
* @param tree tree to read
* @return 0 or an error code
*/
git_index_read_tree :: (index: *git_index, tree: *git_tree) -> s32 #foreign libgit2;

/**
* Write the index as a tree
*
* This method will scan the index and write a representation
* of its current state back to disk; it recursively creates
* tree objects for each of the subtrees stored in the index,
* but only returns the OID of the root tree. This is the OID
* that can be used e.g. to create a commit.
*
* The index instance cannot be bare, and needs to be associated
* to an existing repository.
*
* The index must not contain any file in conflict.
*
* @param out Pointer where to store the OID of the written tree
* @param index Index to write
* @return 0 on success, GIT_EUNMERGED when the index is not clean
* or an error code
*/
git_index_write_tree :: (out: *git_oid, index: *git_index) -> s32 #foreign libgit2;

/**
* Write the index as a tree to the given repository
*
* This method will do the same as `git_index_write_tree`, but
* letting the user choose the repository where the tree will
* be written.
*
* The index must not contain any file in conflict.
*
* @param out Pointer where to store OID of the written tree
* @param index Index to write
* @param repo Repository where to write the tree
* @return 0 on success, GIT_EUNMERGED when the index is not clean
* or an error code
*/
git_index_write_tree_to :: (out: *git_oid, index: *git_index, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Get the count of entries currently in the index
*
* @param index an existing index object
* @return integer of count of current entries
*/
git_index_entrycount :: (index: *git_index) -> u64 #foreign libgit2;

/**
* Clear the contents (all the entries) of an index object.
*
* This clears the index object in memory; changes must be explicitly
* written to disk for them to take effect persistently.
*
* @param index an existing index object
* @return 0 on success, error code < 0 on failure
*/
git_index_clear :: (index: *git_index) -> s32 #foreign libgit2;

/**
* Get a pointer to one of the entries in the index
*
* The entry is not modifiable and should not be freed.  Because the
* `git_index_entry` struct is a publicly defined struct, you should
* be able to make your own permanent copy of the data if necessary.
*
* @param index an existing index object
* @param n the position of the entry
* @return a pointer to the entry; NULL if out of bounds
*/
git_index_get_byindex :: (index: *git_index, n: u64) -> *git_index_entry #foreign libgit2;

/**
* Get a pointer to one of the entries in the index
*
* The entry is not modifiable and should not be freed.  Because the
* `git_index_entry` struct is a publicly defined struct, you should
* be able to make your own permanent copy of the data if necessary.
*
* @param index an existing index object
* @param path path to search
* @param stage stage to search
* @return a pointer to the entry; NULL if it was not found
*/
git_index_get_bypath :: (index: *git_index, path: *u8, stage: s32) -> *git_index_entry #foreign libgit2;

/**
* Remove an entry from the index
*
* @param index an existing index object
* @param path path to search
* @param stage stage to search
* @return 0 or an error code
*/
git_index_remove :: (index: *git_index, path: *u8, stage: s32) -> s32 #foreign libgit2;

/**
* Remove all entries from the index under a given directory
*
* @param index an existing index object
* @param dir container directory path
* @param stage stage to search
* @return 0 or an error code
*/
git_index_remove_directory :: (index: *git_index, dir: *u8, stage: s32) -> s32 #foreign libgit2;

/**
* Add or update an index entry from an in-memory struct
*
* If a previous index entry exists that has the same path and stage
* as the given 'source_entry', it will be replaced.  Otherwise, the
* 'source_entry' will be added.
*
* A full copy (including the 'path' string) of the given
* 'source_entry' will be inserted on the index.
*
* @param index an existing index object
* @param source_entry new entry object
* @return 0 or an error code
*/
git_index_add :: (index: *git_index, source_entry: *git_index_entry) -> s32 #foreign libgit2;

/**
* Return the stage number from a git index entry
*
* This entry is calculated from the entry's flag attribute like this:
*
*    (entry->flags & GIT_INDEX_ENTRY_STAGEMASK) >> GIT_INDEX_ENTRY_STAGESHIFT
*
* @param entry The entry
* @return the stage number
*/
git_index_entry_stage :: (entry: *git_index_entry) -> s32 #foreign libgit2;

/**
* Return whether the given index entry is a conflict (has a high stage
* entry).  This is simply shorthand for `git_index_entry_stage > 0`.
*
* @param entry The entry
* @return 1 if the entry is a conflict entry, 0 otherwise
*/
git_index_entry_is_conflict :: (entry: *git_index_entry) -> s32 #foreign libgit2;

/**
* Create an iterator that will return every entry contained in the
* index at the time of creation.  Entries are returned in order,
* sorted by path.  This iterator is backed by a snapshot that allows
* callers to modify the index while iterating without affecting the
* iterator.
*
* @param iterator_out The newly created iterator
* @param index The index to iterate
* @return 0 or an error code.
*/
git_index_iterator_new :: (iterator_out: **git_index_iterator, index: *git_index) -> s32 #foreign libgit2;

/**
* Return the next index entry in-order from the iterator.
*
* @param out Pointer to store the index entry in
* @param iterator The iterator
* @return 0, GIT_ITEROVER on iteration completion or an error code
*/
git_index_iterator_next :: (out: **git_index_entry, iterator: *git_index_iterator) -> s32 #foreign libgit2;

/**
* Free the index iterator
*
* @param iterator The iterator to free
*/
git_index_iterator_free :: (iterator: *git_index_iterator) -> void #foreign libgit2;

/**
* Add or update an index entry from a file on disk
*
* The file `path` must be relative to the repository's
* working folder and must be readable.
*
* This method will fail in bare index instances.
*
* This forces the file to be added to the index, not looking
* at gitignore rules.  Those rules can be evaluated through
* the git_status APIs (in status.h) before calling this.
*
* If this file currently is the result of a merge conflict, this
* file will no longer be marked as conflicting.  The data about
* the conflict will be moved to the "resolve undo" (REUC) section.
*
* @param index an existing index object
* @param path filename to add
* @return 0 or an error code
*/
git_index_add_bypath :: (index: *git_index, path: *u8) -> s32 #foreign libgit2;

/**
* Add or update an index entry from a buffer in memory
*
* This method will create a blob in the repository that owns the
* index and then add the index entry to the index.  The `path` of the
* entry represents the position of the blob relative to the
* repository's root folder.
*
* If a previous index entry exists that has the same path as the
* given 'entry', it will be replaced.  Otherwise, the 'entry' will be
* added.
*
* This forces the file to be added to the index, not looking
* at gitignore rules.  Those rules can be evaluated through
* the git_status APIs (in status.h) before calling this.
*
* If this file currently is the result of a merge conflict, this
* file will no longer be marked as conflicting.  The data about
* the conflict will be moved to the "resolve undo" (REUC) section.
*
* @param index an existing index object
* @param entry filename to add
* @param buffer data to be written into the blob
* @param len length of the data
* @return 0 or an error code
*/
git_index_add_from_buffer :: (index: *git_index, entry: *git_index_entry, buffer: *void, len: u64) -> s32 #foreign libgit2;

/**
* Remove an index entry corresponding to a file on disk
*
* The file `path` must be relative to the repository's
* working folder.  It may exist.
*
* If this file currently is the result of a merge conflict, this
* file will no longer be marked as conflicting.  The data about
* the conflict will be moved to the "resolve undo" (REUC) section.
*
* @param index an existing index object
* @param path filename to remove
* @return 0 or an error code
*/
git_index_remove_bypath :: (index: *git_index, path: *u8) -> s32 #foreign libgit2;

/**
* Add or update index entries matching files in the working directory.
*
* This method will fail in bare index instances.
*
* The `pathspec` is a list of file names or shell glob patterns that will
* be matched against files in the repository's working directory.  Each
* file that matches will be added to the index (either updating an
* existing entry or adding a new entry).  You can disable glob expansion
* and force exact matching with the `GIT_INDEX_ADD_DISABLE_PATHSPEC_MATCH`
* flag.
*
* Files that are ignored will be skipped (unlike `git_index_add_bypath`).
* If a file is already tracked in the index, then it *will* be updated
* even if it is ignored.  Pass the `GIT_INDEX_ADD_FORCE` flag to skip
* the checking of ignore rules.
*
* To emulate `git add -A` and generate an error if the pathspec contains
* the exact path of an ignored file (when not using FORCE), add the
* `GIT_INDEX_ADD_CHECK_PATHSPEC` flag.  This checks that each entry
* in the `pathspec` that is an exact match to a filename on disk is
* either not ignored or already in the index.  If this check fails, the
* function will return GIT_EINVALIDSPEC.
*
* To emulate `git add -A` with the "dry-run" option, just use a callback
* function that always returns a positive value.  See below for details.
*
* If any files are currently the result of a merge conflict, those files
* will no longer be marked as conflicting.  The data about the conflicts
* will be moved to the "resolve undo" (REUC) section.
*
* If you provide a callback function, it will be invoked on each matching
* item in the working directory immediately *before* it is added to /
* updated in the index.  Returning zero will add the item to the index,
* greater than zero will skip the item, and less than zero will abort the
* scan and return that value to the caller.
*
* @param index an existing index object
* @param pathspec array of path patterns
* @param flags combination of git_index_add_option_t flags
* @param callback notification callback for each added/updated path (also
*                 gets index of matching pathspec entry); can be NULL;
*                 return 0 to add, >0 to skip, <0 to abort scan.
* @param payload payload passed through to callback function
* @return 0 on success, negative callback return value, or error code
*/
git_index_add_all :: (index: *git_index, pathspec: *git_strarray, flags: u32, callback: git_index_matched_path_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Remove all matching index entries.
*
* If you provide a callback function, it will be invoked on each matching
* item in the index immediately *before* it is removed.  Return 0 to
* remove the item, > 0 to skip the item, and < 0 to abort the scan.
*
* @param index An existing index object
* @param pathspec array of path patterns
* @param callback notification callback for each removed path (also
*                 gets index of matching pathspec entry); can be NULL;
*                 return 0 to add, >0 to skip, <0 to abort scan.
* @param payload payload passed through to callback function
* @return 0 on success, negative callback return value, or error code
*/
git_index_remove_all :: (index: *git_index, pathspec: *git_strarray, callback: git_index_matched_path_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Update all index entries to match the working directory
*
* This method will fail in bare index instances.
*
* This scans the existing index entries and synchronizes them with the
* working directory, deleting them if the corresponding working directory
* file no longer exists otherwise updating the information (including
* adding the latest version of file to the ODB if needed).
*
* If you provide a callback function, it will be invoked on each matching
* item in the index immediately *before* it is updated (either refreshed
* or removed depending on working directory state).  Return 0 to proceed
* with updating the item, > 0 to skip the item, and < 0 to abort the scan.
*
* @param index An existing index object
* @param pathspec array of path patterns
* @param callback notification callback for each updated path (also
*                 gets index of matching pathspec entry); can be NULL;
*                 return 0 to add, >0 to skip, <0 to abort scan.
* @param payload payload passed through to callback function
* @return 0 on success, negative callback return value, or error code
*/
git_index_update_all :: (index: *git_index, pathspec: *git_strarray, callback: git_index_matched_path_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Find the first position of any entries which point to given
* path in the Git index.
*
* @param at_pos the address to which the position of the index entry is written (optional)
* @param index an existing index object
* @param path path to search
* @return 0 or an error code
*/
git_index_find :: (at_pos: *u64, index: *git_index, path: *u8) -> s32 #foreign libgit2;

/**
* Find the first position of any entries matching a prefix. To find the first position
* of a path inside a given folder, suffix the prefix with a '/'.
*
* @param at_pos the address to which the position of the index entry is written (optional)
* @param index an existing index object
* @param prefix the prefix to search for
* @return 0 or an error code
*/
git_index_find_prefix :: (at_pos: *u64, index: *git_index, prefix: *u8) -> s32 #foreign libgit2;

/**
* Add or update index entries to represent a conflict.  Any staged
* entries that exist at the given paths will be removed.
*
* The entries are the entries from the tree included in the merge.  Any
* entry may be null to indicate that that file was not present in the
* trees during the merge.  For example, ancestor_entry may be NULL to
* indicate that a file was added in both branches and must be resolved.
*
* @param index an existing index object
* @param ancestor_entry the entry data for the ancestor of the conflict
* @param our_entry the entry data for our side of the merge conflict
* @param their_entry the entry data for their side of the merge conflict
* @return 0 or an error code
*/
git_index_conflict_add :: (index: *git_index, ancestor_entry: *git_index_entry, our_entry: *git_index_entry, their_entry: *git_index_entry) -> s32 #foreign libgit2;

/**
* Get the index entries that represent a conflict of a single file.
*
* The entries are not modifiable and should not be freed.  Because the
* `git_index_entry` struct is a publicly defined struct, you should
* be able to make your own permanent copy of the data if necessary.
*
* @param ancestor_out Pointer to store the ancestor entry
* @param our_out Pointer to store the our entry
* @param their_out Pointer to store the their entry
* @param index an existing index object
* @param path path to search
* @return 0 or an error code
*/
git_index_conflict_get :: (ancestor_out: **git_index_entry, our_out: **git_index_entry, their_out: **git_index_entry, index: *git_index, path: *u8) -> s32 #foreign libgit2;

/**
* Removes the index entries that represent a conflict of a single file.
*
* @param index an existing index object
* @param path path to remove conflicts for
* @return 0 or an error code
*/
git_index_conflict_remove :: (index: *git_index, path: *u8) -> s32 #foreign libgit2;

/**
* Remove all conflicts in the index (entries with a stage greater than 0).
*
* @param index an existing index object
* @return 0 or an error code
*/
git_index_conflict_cleanup :: (index: *git_index) -> s32 #foreign libgit2;

/**
* Determine if the index contains entries representing file conflicts.
*
* @param index An existing index object.
* @return 1 if at least one conflict is found, 0 otherwise.
*/
git_index_has_conflicts :: (index: *git_index) -> s32 #foreign libgit2;

/**
* Create an iterator for the conflicts in the index.
*
* The index must not be modified while iterating; the results are undefined.
*
* @param iterator_out The newly created conflict iterator
* @param index The index to scan
* @return 0 or an error code
*/
git_index_conflict_iterator_new :: (iterator_out: **git_index_conflict_iterator, index: *git_index) -> s32 #foreign libgit2;

/**
* Returns the current conflict (ancestor, ours and theirs entry) and
* advance the iterator internally to the next value.
*
* @param ancestor_out Pointer to store the ancestor side of the conflict
* @param our_out Pointer to store our side of the conflict
* @param their_out Pointer to store their side of the conflict
* @param iterator The conflict iterator.
* @return 0 (no error), GIT_ITEROVER (iteration is done) or an error code
*         (negative value)
*/
git_index_conflict_next :: (ancestor_out: **git_index_entry, our_out: **git_index_entry, their_out: **git_index_entry, iterator: *git_index_conflict_iterator) -> s32 #foreign libgit2;

/**
* Frees a `git_index_conflict_iterator`.
*
* @param iterator pointer to the iterator
*/
git_index_conflict_iterator_free :: (iterator: *git_index_conflict_iterator) -> void #foreign libgit2;

/**
* The file inputs to `git_merge_file`.  Callers should populate the
* `git_merge_file_input` structure with descriptions of the files in
* each side of the conflict for use in producing the merge file.
*/
git_merge_file_input :: struct {
    version: u32;

    /** Pointer to the contents of the file. */
    ptr:     *u8;

    /** Size of the contents pointed to in `ptr`. */
    size:    u64;

    /** File name of the conflicted file, or `NULL` to not merge the path. */
    path:    *u8;

    /** File mode of the conflicted file, or `0` to not merge the mode. */
    mode:    u32;
}

/**
* Initializes a `git_merge_file_input` with default values. Equivalent to
* creating an instance with GIT_MERGE_FILE_INPUT_INIT.
*
* @param opts the `git_merge_file_input` instance to initialize.
* @param version the version of the struct; you should pass
*        `GIT_MERGE_FILE_INPUT_VERSION` here.
* @return Zero on success; -1 on failure.
*/
git_merge_file_input_init :: (opts: *git_merge_file_input, version: u32) -> s32 #foreign libgit2;

/**
* Flags for `git_merge` options.  A combination of these flags can be
* passed in via the `flags` value in the `git_merge_options`.
*/
git_merge_flag_t :: enum s32 {
    FIND_RENAMES     :: 1;

    FAIL_ON_CONFLICT :: 2;

    SKIP_REUC        :: 4;

    NO_RECURSIVE     :: 8;

    VIRTUAL_BASE     :: 16;
}

/**
* Merge file favor options for `git_merge_options` instruct the file-level
* merging functionality how to deal with conflicting regions of the files.
*/
git_merge_file_favor_t :: enum s32 {
    NORMAL :: 0;

    OURS   :: 1;

    THEIRS :: 2;

    UNION  :: 3;
}

/**
* File merging flags
*/
git_merge_file_flag_t :: enum s32 {
    DEFAULT                  :: 0;

    STYLE_MERGE              :: 1;

    STYLE_DIFF3              :: 2;

    SIMPLIFY_ALNUM           :: 4;

    IGNORE_WHITESPACE        :: 8;

    IGNORE_WHITESPACE_CHANGE :: 16;

    IGNORE_WHITESPACE_EOL    :: 32;

    DIFF_PATIENCE            :: 64;

    DIFF_MINIMAL             :: 128;

    STYLE_ZDIFF3             :: 256;

    ACCEPT_CONFLICTS         :: 512;
}

/**
* Options for merging a file
*/
git_merge_file_options :: struct {
    version:        u32;

    /**
    * Label for the ancestor file side of the conflict which will be prepended
    * to labels in diff3-format merge files.
    */
    ancestor_label: *u8;

    /**
    * Label for our file side of the conflict which will be prepended
    * to labels in merge files.
    */
    our_label:      *u8;

    /**
    * Label for their file side of the conflict which will be prepended
    * to labels in merge files.
    */
    their_label:    *u8;

    /** The file to favor in region conflicts. */
    favor:          git_merge_file_favor_t;

    /** see `git_merge_file_flag_t` above */
    flags:          u32;

    /** The size of conflict markers (eg, "<<<<<<<").  Default is
    * GIT_MERGE_CONFLICT_MARKER_SIZE. */
    marker_size:    u16;
}

/**
* Initialize git_merge_file_options structure
*
* Initializes a `git_merge_file_options` with default values. Equivalent to
* creating an instance with `GIT_MERGE_FILE_OPTIONS_INIT`.
*
* @param opts The `git_merge_file_options` struct to initialize.
* @param version The struct version; pass `GIT_MERGE_FILE_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_merge_file_options_init :: (opts: *git_merge_file_options, version: u32) -> s32 #foreign libgit2;

/**
* Information about file-level merging
*/
git_merge_file_result :: struct {
    /**
    * True if the output was automerged, false if the output contains
    * conflict markers.
    */
    automergeable: u32;

    /**
    * The path that the resultant merge file should use, or NULL if a
    * filename conflict would occur.
    */
    path:          *u8;

    /** The mode that the resultant merge file should use.  */
    mode:          u32;

    /** The contents of the merge. */
    ptr:           *u8;

    /** The length of the merge contents. */
    len:           u64;
}

/**
* Merging options
*/
git_merge_options :: struct {
    version:          u32;

    /** See `git_merge_flag_t` above */
    flags:            u32;

    /**
    * Similarity to consider a file renamed (default 50).  If
    * `GIT_MERGE_FIND_RENAMES` is enabled, added files will be compared
    * with deleted files to determine their similarity.  Files that are
    * more similar than the rename threshold (percentage-wise) will be
    * treated as a rename.
    */
    rename_threshold: u32;

    /**
    * Maximum similarity sources to examine for renames (default 200).
    * If the number of rename candidates (add / delete pairs) is greater
    * than this value, inexact rename detection is aborted.
    *
    * This setting overrides the `merge.renameLimit` configuration value.
    */
    target_limit:     u32;

    /** Pluggable similarity metric; pass NULL to use internal metric */
    metric:           *git_diff_similarity_metric;

    /**
    * Maximum number of times to merge common ancestors to build a
    * virtual merge base when faced with criss-cross merges.  When this
    * limit is reached, the next ancestor will simply be used instead of
    * attempting to merge it.  The default is unlimited.
    */
    recursion_limit:  u32;

    /**
    * Default merge driver to be used when both sides of a merge have
    * changed.  The default is the `text` driver.
    */
    default_driver:   *u8;

    /**
    * Flags for handling conflicting content, to be used with the standard
    * (`text`) merge driver.
    */
    file_favor:       git_merge_file_favor_t;

    /** see `git_merge_file_flag_t` above */
    file_flags:       u32;
}

/**
* Initialize git_merge_options structure
*
* Initializes a `git_merge_options` with default values. Equivalent to
* creating an instance with `GIT_MERGE_OPTIONS_INIT`.
*
* @param opts The `git_merge_options` struct to initialize.
* @param version The struct version; pass `GIT_MERGE_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_merge_options_init :: (opts: *git_merge_options, version: u32) -> s32 #foreign libgit2;

/**
* The results of `git_merge_analysis` indicate the merge opportunities.
*/
git_merge_analysis_t :: enum s32 {
    NONE        :: 0;

    NORMAL      :: 1;

    UP_TO_DATE  :: 2;

    FASTFORWARD :: 4;

    UNBORN      :: 8;
}

/**
* The user's stated preference for merges.
*/
git_merge_preference_t :: enum s32 {
    NONE             :: 0;

    NO_FASTFORWARD   :: 1;

    FASTFORWARD_ONLY :: 2;
}

/**
* Analyzes the given branch(es) and determines the opportunities for
* merging them into the HEAD of the repository.
*
* @param analysis_out analysis enumeration that the result is written into
* @param preference_out One of the `git_merge_preference_t` flag.
* @param repo the repository to merge
* @param their_heads the heads to merge into
* @param their_heads_len the number of heads to merge
* @return 0 on success or error code
*/
git_merge_analysis :: (analysis_out: *git_merge_analysis_t, preference_out: *git_merge_preference_t, repo: *git_repository, their_heads: **git_annotated_commit, their_heads_len: u64) -> s32 #foreign libgit2;

/**
* Analyzes the given branch(es) and determines the opportunities for
* merging them into a reference.
*
* @param analysis_out analysis enumeration that the result is written into
* @param preference_out One of the `git_merge_preference_t` flag.
* @param repo the repository to merge
* @param our_ref the reference to perform the analysis from
* @param their_heads the heads to merge into
* @param their_heads_len the number of heads to merge
* @return 0 on success or error code
*/
git_merge_analysis_for_ref :: (analysis_out: *git_merge_analysis_t, preference_out: *git_merge_preference_t, repo: *git_repository, our_ref: *git_reference, their_heads: **git_annotated_commit, their_heads_len: u64) -> s32 #foreign libgit2;

/**
* Find a merge base between two commits
*
* @param out the OID of a merge base between 'one' and 'two'
* @param repo the repository where the commits exist
* @param one one of the commits
* @param two the other commit
* @return 0 on success, GIT_ENOTFOUND if not found or error code
*/
git_merge_base :: (out: *git_oid, repo: *git_repository, one: *git_oid, two: *git_oid) -> s32 #foreign libgit2;

/**
* Find merge bases between two commits
*
* @param out array in which to store the resulting ids
* @param repo the repository where the commits exist
* @param one one of the commits
* @param two the other commit
* @return 0 on success, GIT_ENOTFOUND if not found or error code
*/
git_merge_bases :: (out: *git_oidarray, repo: *git_repository, one: *git_oid, two: *git_oid) -> s32 #foreign libgit2;

/**
* Find a merge base given a list of commits
*
* @param out the OID of a merge base considering all the commits
* @param repo the repository where the commits exist
* @param length The number of commits in the provided `input_array`
* @param input_array oids of the commits
* @return Zero on success; GIT_ENOTFOUND or -1 on failure.
*/
git_merge_base_many :: (out: *git_oid, repo: *git_repository, length: u64, input_array: *git_oid) -> s32 #foreign libgit2;

/**
* Find all merge bases given a list of commits
*
* This behaves similar to [`git merge-base`](https://git-scm.com/docs/git-merge-base#_discussion).
*
* Given three commits `a`, `b`, and `c`, `merge_base_many`
* will compute a hypothetical commit `m`, which is a merge between `b`
* and `c`.

* For example, with the following topology:
* ```text
*        o---o---o---o---C
*       /
*      /   o---o---o---B
*     /   /
* ---2---1---o---o---o---A
* ```
*
* the result of `merge_base_many` given `a`, `b`, and `c` is 1. This is
* because the equivalent topology with the imaginary merge commit `m`
* between `b` and `c` is:
* ```text
*        o---o---o---o---o
*       /                 \
*      /   o---o---o---o---M
*     /   /
* ---2---1---o---o---o---A
* ```
*
* and the result of `merge_base_many` given `a` and `m` is 1.
*
* If you're looking to recieve the common ancestor between all the
* given commits, use `merge_base_octopus`.
*
* @param out array in which to store the resulting ids
* @param repo the repository where the commits exist
* @param length The number of commits in the provided `input_array`
* @param input_array oids of the commits
* @return Zero on success; GIT_ENOTFOUND or -1 on failure.
*/
git_merge_bases_many :: (out: *git_oidarray, repo: *git_repository, length: u64, input_array: *git_oid) -> s32 #foreign libgit2;

/**
* Find a merge base in preparation for an octopus merge
*
* @param out the OID of a merge base considering all the commits
* @param repo the repository where the commits exist
* @param length The number of commits in the provided `input_array`
* @param input_array oids of the commits
* @return Zero on success; GIT_ENOTFOUND or -1 on failure.
*/
git_merge_base_octopus :: (out: *git_oid, repo: *git_repository, length: u64, input_array: *git_oid) -> s32 #foreign libgit2;

/**
* Merge two files as they exist in the in-memory data structures, using
* the given common ancestor as the baseline, producing a
* `git_merge_file_result` that reflects the merge result.  The
* `git_merge_file_result` must be freed with `git_merge_file_result_free`.
*
* Note that this function does not reference a repository and any
* configuration must be passed as `git_merge_file_options`.
*
* @param out The git_merge_file_result to be filled in
* @param ancestor The contents of the ancestor file
* @param ours The contents of the file in "our" side
* @param theirs The contents of the file in "their" side
* @param opts The merge file options or `NULL` for defaults
* @return 0 on success or error code
*/
git_merge_file :: (out: *git_merge_file_result, ancestor: *git_merge_file_input, ours: *git_merge_file_input, theirs: *git_merge_file_input, opts: *git_merge_file_options) -> s32 #foreign libgit2;

/**
* Merge two files as they exist in the index, using the given common
* ancestor as the baseline, producing a `git_merge_file_result` that
* reflects the merge result.  The `git_merge_file_result` must be
* freed with `git_merge_file_result_free`.
*
* At least one of `ancestor`, `ours`, or `theirs` must be non-null.
*
* @param out The git_merge_file_result to be filled in
* @param repo The repository
* @param ancestor The index entry for the ancestor file (stage level 1)
* @param ours The index entry for our file (stage level 2)
* @param theirs The index entry for their file (stage level 3)
* @param opts The merge file options or NULL
* @return 0 on success or error code
*/
git_merge_file_from_index :: (out: *git_merge_file_result, repo: *git_repository, ancestor: *git_index_entry, ours: *git_index_entry, theirs: *git_index_entry, opts: *git_merge_file_options) -> s32 #foreign libgit2;

/**
* Frees a `git_merge_file_result`.
*
* @param result The result to free or `NULL`
*/
git_merge_file_result_free :: (result: *git_merge_file_result) -> void #foreign libgit2;

/**
* Merge two trees, producing a `git_index` that reflects the result of
* the merge.  The index may be written as-is to the working directory
* or checked out.  If the index is to be converted to a tree, the caller
* should resolve any conflicts that arose as part of the merge.
*
* The returned index must be freed explicitly with `git_index_free`.
*
* @param out pointer to store the index result in
* @param repo repository that contains the given trees
* @param ancestor_tree the common ancestor between the trees (or null if none)
* @param our_tree the tree that reflects the destination tree
* @param their_tree the tree to merge in to `our_tree`
* @param opts the merge tree options (or null for defaults)
* @return 0 on success or error code
*/
git_merge_trees :: (out: **git_index, repo: *git_repository, ancestor_tree: *git_tree, our_tree: *git_tree, their_tree: *git_tree, opts: *git_merge_options) -> s32 #foreign libgit2;

/**
* Merge two commits, producing a `git_index` that reflects the result of
* the merge.  The index may be written as-is to the working directory
* or checked out.  If the index is to be converted to a tree, the caller
* should resolve any conflicts that arose as part of the merge.
*
* The returned index must be freed explicitly with `git_index_free`.
*
* @param out pointer to store the index result in
* @param repo repository that contains the given trees
* @param our_commit the commit that reflects the destination tree
* @param their_commit the commit to merge in to `our_commit`
* @param opts the merge tree options (or null for defaults)
* @return 0 on success or error code
*/
git_merge_commits :: (out: **git_index, repo: *git_repository, our_commit: *git_commit, their_commit: *git_commit, opts: *git_merge_options) -> s32 #foreign libgit2;

/**
* Merges the given commit(s) into HEAD, writing the results into the working
* directory.  Any changes are staged for commit and any conflicts are written
* to the index.  Callers should inspect the repository's index after this
* completes, resolve any conflicts and prepare a commit.
*
* For compatibility with git, the repository is put into a merging
* state. Once the commit is done (or if the user wishes to abort),
* you should clear this state by calling
* `git_repository_state_cleanup()`.
*
* @param repo the repository to merge
* @param their_heads the heads to merge into
* @param their_heads_len the number of heads to merge
* @param merge_opts merge options
* @param checkout_opts checkout options
* @return 0 on success or error code
*/
git_merge :: (repo: *git_repository, their_heads: **git_annotated_commit, their_heads_len: u64, merge_opts: *git_merge_options, checkout_opts: *git_checkout_options) -> s32 #foreign libgit2;

/**
* Cherry-pick options
*/
git_cherrypick_options :: struct {
    version:       u32;

    /** For merge commits, the "mainline" is treated as the parent. */
    mainline:      u32;

    merge_opts:    git_merge_options; /**< Options for the merging */
    checkout_opts: git_checkout_options; /**< Options for the checkout */
}

/**
* Initialize git_cherrypick_options structure
*
* Initializes a `git_cherrypick_options` with default values. Equivalent to creating
* an instance with GIT_CHERRYPICK_OPTIONS_INIT.
*
* @param opts The `git_cherrypick_options` struct to initialize.
* @param version The struct version; pass `GIT_CHERRYPICK_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_cherrypick_options_init :: (opts: *git_cherrypick_options, version: u32) -> s32 #foreign libgit2;

/**
* Cherry-picks the given commit against the given "our" commit, producing an
* index that reflects the result of the cherry-pick.
*
* The returned index must be freed explicitly with `git_index_free`.
*
* @param out pointer to store the index result in
* @param repo the repository that contains the given commits
* @param cherrypick_commit the commit to cherry-pick
* @param our_commit the commit to cherry-pick against (eg, HEAD)
* @param mainline the parent of the `cherrypick_commit`, if it is a merge
* @param merge_options the merge options (or null for defaults)
* @return zero on success, -1 on failure.
*/
git_cherrypick_commit :: (out: **git_index, repo: *git_repository, cherrypick_commit: *git_commit, our_commit: *git_commit, mainline: u32, merge_options: *git_merge_options) -> s32 #foreign libgit2;

/**
* Cherry-pick the given commit, producing changes in the index and working directory.
*
* @param repo the repository to cherry-pick
* @param commit the commit to cherry-pick
* @param cherrypick_options the cherry-pick options (or null for defaults)
* @return zero on success, -1 on failure.
*/
git_cherrypick :: (repo: *git_repository, commit: *git_commit, cherrypick_options: *git_cherrypick_options) -> s32 #foreign libgit2;

/**
* Direction of the connection.
*
* We need this because we need to know whether we should call
* git-upload-pack or git-receive-pack on the remote end when get_refs
* gets called.
*/
git_direction :: enum s32 {
    FETCH :: 0;
    PUSH  :: 1;
}

/**
* Description of a reference advertised by a remote server, given out
* on `ls` calls.
*/
git_remote_head :: struct {
    local:         s32; /* available locally */
    oid:           git_oid;
    loid:          git_oid;
    name:          *u8;

    /**
    * If the server send a symref mapping for this ref, this will
    * point to the target.
    */
    symref_target: *u8;
}

/**
* Parse a given refspec string
*
* @param refspec a pointer to hold the refspec handle
* @param input the refspec string
* @param is_fetch is this a refspec for a fetch
* @return 0 if the refspec string could be parsed, -1 otherwise
*/
git_refspec_parse :: (refspec: **git_refspec, input: *u8, is_fetch: s32) -> s32 #foreign libgit2;

/**
* Free a refspec object which has been created by git_refspec_parse
*
* @param refspec the refspec object
*/
git_refspec_free :: (refspec: *git_refspec) -> void #foreign libgit2;

/**
* Get the source specifier
*
* @param refspec the refspec
* @return the refspec's source specifier
*/
git_refspec_src :: (refspec: *git_refspec) -> *u8 #foreign libgit2;

/**
* Get the destination specifier
*
* @param refspec the refspec
* @return the refspec's destination specifier
*/
git_refspec_dst :: (refspec: *git_refspec) -> *u8 #foreign libgit2;

/**
* Get the refspec's string
*
* @param refspec the refspec
* @return the refspec's original string
*/
git_refspec_string :: (refspec: *git_refspec) -> *u8 #foreign libgit2;

/**
* Get the force update setting
*
* @param refspec the refspec
* @return 1 if force update has been set, 0 otherwise
*/
git_refspec_force :: (refspec: *git_refspec) -> s32 #foreign libgit2;

/**
* Get the refspec's direction.
*
* @param spec refspec
* @return GIT_DIRECTION_FETCH or GIT_DIRECTION_PUSH
*/
git_refspec_direction :: (spec: *git_refspec) -> git_direction #foreign libgit2;

/**
* Check if a refspec's source descriptor matches a negative reference
*
* @param refspec the refspec
* @param refname the name of the reference to check
* @return 1 if the refspec matches, 0 otherwise
*/
git_refspec_src_matches_negative :: (refspec: *git_refspec, refname: *u8) -> s32 #foreign libgit2;

/**
* Check if a refspec's source descriptor matches a reference
*
* @param refspec the refspec
* @param refname the name of the reference to check
* @return 1 if the refspec matches, 0 otherwise
*/
git_refspec_src_matches :: (refspec: *git_refspec, refname: *u8) -> s32 #foreign libgit2;

/**
* Check if a refspec's destination descriptor matches a reference
*
* @param refspec the refspec
* @param refname the name of the reference to check
* @return 1 if the refspec matches, 0 otherwise
*/
git_refspec_dst_matches :: (refspec: *git_refspec, refname: *u8) -> s32 #foreign libgit2;

/**
* Transform a reference to its target following the refspec's rules
*
* @param out where to store the target name
* @param spec the refspec
* @param name the name of the reference to transform
* @return 0, GIT_EBUFS or another error
*/
git_refspec_transform :: (out: *git_buf, spec: *git_refspec, name: *u8) -> s32 #foreign libgit2;

/**
* Transform a target reference to its source reference following the refspec's rules
*
* @param out where to store the source reference name
* @param spec the refspec
* @param name the name of the reference to transform
* @return 0, GIT_EBUFS or another error
*/
git_refspec_rtransform :: (out: *git_buf, spec: *git_refspec, name: *u8) -> s32 #foreign libgit2;

/**
* Supported credential types
*
* This represents the various types of authentication methods supported by
* the library.
*/
git_credential_t :: enum s32 {
    USERPASS_PLAINTEXT :: 1;

    SSH_KEY            :: 2;

    SSH_CUSTOM         :: 4;

    DEFAULT            :: 8;

    SSH_INTERACTIVE    :: 16;

    USERNAME           :: 32;

    SSH_MEMORY         :: 64;
}

/** A key for NTLM/Kerberos "default" credentials */
git_credential_default :: git_credential;

/**
* Credential acquisition callback.
*
* This callback is usually involved any time another system might need
* authentication. As such, you are expected to provide a valid
* git_credential object back, depending on allowed_types (a
* git_credential_t bitmask).
*
* Note that most authentication details are your responsibility - this
* callback will be called until the authentication succeeds, or you report
* an error. As such, it's easy to get in a loop if you fail to stop providing
* the same incorrect credentials.
*
* @param[out] out The newly created credential object.
* @param url The resource for which we are demanding a credential.
* @param username_from_url The username that was embedded in a "user\@host"
*                          remote url, or NULL if not included.
* @param allowed_types A bitmask stating which credential types are OK to return.
* @param payload The payload provided when specifying this callback.
* @return 0 for success, < 0 to indicate an error, > 0 to indicate
*       no credential was acquired
*/
git_credential_acquire_cb :: #type (out: **git_credential, url: *u8, username_from_url: *u8, allowed_types: u32, payload: *void) -> s32 #c_call;

/**
* Free a credential.
*
* This is only necessary if you own the object; that is, if you are a
* transport.
*
* @param cred the object to free
*/
git_credential_free :: (cred: *git_credential) -> void #foreign libgit2;

/**
* Check whether a credential object contains username information.
*
* @param cred object to check
* @return 1 if the credential object has non-NULL username, 0 otherwise
*/
git_credential_has_username :: (cred: *git_credential) -> s32 #foreign libgit2;

/**
* Return the username associated with a credential object.
*
* @param cred object to check
* @return the credential username, or NULL if not applicable
*/
git_credential_get_username :: (cred: *git_credential) -> *u8 #foreign libgit2;

/**
* Create a new plain-text username and password credential object.
* The supplied credential parameter will be internally duplicated.
*
* @param out The newly created credential object.
* @param username The username of the credential.
* @param password The password of the credential.
* @return 0 for success or an error code for failure
*/
git_credential_userpass_plaintext_new :: (out: **git_credential, username: *u8, password: *u8) -> s32 #foreign libgit2;

/**
* Create a "default" credential usable for Negotiate mechanisms like NTLM
* or Kerberos authentication.
*
* @param out The newly created credential object.
* @return 0 for success or an error code for failure
*/
git_credential_default_new :: (out: **git_credential) -> s32 #foreign libgit2;

/**
* Create a credential to specify a username.
*
* This is used with ssh authentication to query for the username if
* none is specified in the url.
*
* @param out The newly created credential object.
* @param username The username to authenticate with
* @return 0 for success or an error code for failure
*/
git_credential_username_new :: (out: **git_credential, username: *u8) -> s32 #foreign libgit2;

/**
* Create a new passphrase-protected ssh key credential object.
* The supplied credential parameter will be internally duplicated.
*
* @param out The newly created credential object.
* @param username username to use to authenticate
* @param publickey The path to the public key of the credential.
* @param privatekey The path to the private key of the credential.
* @param passphrase The passphrase of the credential.
* @return 0 for success or an error code for failure
*/
git_credential_ssh_key_new :: (out: **git_credential, username: *u8, publickey: *u8, privatekey: *u8, passphrase: *u8) -> s32 #foreign libgit2;

/**
* Create a new ssh key credential object reading the keys from memory.
*
* @param out The newly created credential object.
* @param username username to use to authenticate.
* @param publickey The public key of the credential.
* @param privatekey The private key of the credential.
* @param passphrase The passphrase of the credential.
* @return 0 for success or an error code for failure
*/
git_credential_ssh_key_memory_new :: (out: **git_credential, username: *u8, publickey: *u8, privatekey: *u8, passphrase: *u8) -> s32 #foreign libgit2;

_LIBSSH2_SESSION :: struct {}
LIBSSH2_SESSION :: _LIBSSH2_SESSION;
_LIBSSH2_USERAUTH_KBDINT_PROMPT :: struct {}
LIBSSH2_USERAUTH_KBDINT_PROMPT :: _LIBSSH2_USERAUTH_KBDINT_PROMPT;
_LIBSSH2_USERAUTH_KBDINT_RESPONSE :: struct {}
LIBSSH2_USERAUTH_KBDINT_RESPONSE :: _LIBSSH2_USERAUTH_KBDINT_RESPONSE;

/**
* Callback for interactive SSH credentials.
*
* @param name the name
* @param name_len the length of the name
* @param instruction the authentication instruction
* @param instruction_len the length of the instruction
* @param num_prompts the number of prompts
* @param prompts the prompts
* @param responses the responses
* @param abstract the abstract
*/
git_credential_ssh_interactive_cb :: #type (name: *u8, name_len: s32, instruction: *u8, instruction_len: s32, num_prompts: s32, prompts: *LIBSSH2_USERAUTH_KBDINT_PROMPT, responses: *LIBSSH2_USERAUTH_KBDINT_RESPONSE, abstract: **void) -> void #c_call;

/**
* Create a new ssh keyboard-interactive based credential object.
* The supplied credential parameter will be internally duplicated.
*
* @param out The newly created credential object.
* @param username Username to use to authenticate.
* @param prompt_callback The callback method used for prompts.
* @param payload Additional data to pass to the callback.
* @return 0 for success or an error code for failure.
*/
git_credential_ssh_interactive_new :: (out: **git_credential, username: *u8, prompt_callback: git_credential_ssh_interactive_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Create a new ssh key credential object used for querying an ssh-agent.
* The supplied credential parameter will be internally duplicated.
*
* @param out The newly created credential object.
* @param username username to use to authenticate
* @return 0 for success or an error code for failure
*/
git_credential_ssh_key_from_agent :: (out: **git_credential, username: *u8) -> s32 #foreign libgit2;

/**
* Callback for credential signing.
*
* @param session the libssh2 session
* @param sig the signature
* @param sig_len the length of the signature
* @param data the data
* @param data_len the length of the data
* @param abstract the abstract
* @return 0 for success, < 0 to indicate an error, > 0 to indicate
*       no credential was acquired
*/
git_credential_sign_cb :: #type (session: *LIBSSH2_SESSION, sig: **u8, sig_len: *u64, data: *u8, data_len: u64, abstract: **void) -> s32 #c_call;

/**
* Create an ssh key credential with a custom signing function.
*
* This lets you use your own function to sign the challenge.
*
* This function and its credential type is provided for completeness
* and wraps `libssh2_userauth_publickey()`, which is undocumented.
*
* The supplied credential parameter will be internally duplicated.
*
* @param out The newly created credential object.
* @param username username to use to authenticate
* @param publickey The bytes of the public key.
* @param publickey_len The length of the public key in bytes.
* @param sign_callback The callback method to sign the data during the challenge.
* @param payload Additional data to pass to the callback.
* @return 0 for success or an error code for failure
*/
git_credential_ssh_custom_new :: (out: **git_credential, username: *u8, publickey: *u8, publickey_len: u64, sign_callback: git_credential_sign_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Callback for messages received by the transport.
*
* Return a negative value to cancel the network operation.
*
* @param str The message from the transport
* @param len The length of the message
* @param payload Payload provided by the caller
* @return 0 on success or an error code
*/
git_transport_message_cb :: #type (str: *u8, len: s32, payload: *void) -> s32 #c_call;

/**
* Signature of a function which creates a transport.
*
* @param out the transport generate
* @param owner the owner for the transport
* @param param the param to the transport creation
* @return 0 on success or an error code
*/
git_transport_cb :: #type (out: **git_transport, owner: *git_remote, param: *void) -> s32 #c_call;

/**
* Stages that are reported by the packbuilder progress callback.
*/
git_packbuilder_stage_t :: enum s32 {
    ADDING_OBJECTS :: 0;
    DELTAFICATION  :: 1;
}

/**
* Initialize a new packbuilder
*
* @param out The new packbuilder object
* @param repo The repository
*
* @return 0 or an error code
*/
git_packbuilder_new :: (out: **git_packbuilder, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Set number of threads to spawn
*
* By default, libgit2 won't spawn any threads at all;
* when set to 0, libgit2 will autodetect the number of
* CPUs.
*
* @param pb The packbuilder
* @param n Number of threads to spawn
* @return number of actual threads to be used
*/
git_packbuilder_set_threads :: (pb: *git_packbuilder, n: u32) -> u32 #foreign libgit2;

/**
* Insert a single object
*
* For an optimal pack it's mandatory to insert objects in recency order,
* commits followed by trees and blobs.
*
* @param pb The packbuilder
* @param id The oid of the commit
* @param name The name; might be NULL
*
* @return 0 or an error code
*/
git_packbuilder_insert :: (pb: *git_packbuilder, id: *git_oid, name: *u8) -> s32 #foreign libgit2;

/**
* Insert a root tree object
*
* This will add the tree as well as all referenced trees and blobs.
*
* @param pb The packbuilder
* @param id The oid of the root tree
*
* @return 0 or an error code
*/
git_packbuilder_insert_tree :: (pb: *git_packbuilder, id: *git_oid) -> s32 #foreign libgit2;

/**
* Insert a commit object
*
* This will add a commit as well as the completed referenced tree.
*
* @param pb The packbuilder
* @param id The oid of the commit
*
* @return 0 or an error code
*/
git_packbuilder_insert_commit :: (pb: *git_packbuilder, id: *git_oid) -> s32 #foreign libgit2;

/**
* Insert objects as given by the walk
*
* Those commits and all objects they reference will be inserted into
* the packbuilder.
*
* @param pb the packbuilder
* @param walk the revwalk to use to fill the packbuilder
*
* @return 0 or an error code
*/
git_packbuilder_insert_walk :: (pb: *git_packbuilder, walk: *git_revwalk) -> s32 #foreign libgit2;

/**
* Recursively insert an object and its referenced objects
*
* Insert the object as well as any object it references.
*
* @param pb the packbuilder
* @param id the id of the root object to insert
* @param name optional name for the object
* @return 0 or an error code
*/
git_packbuilder_insert_recur :: (pb: *git_packbuilder, id: *git_oid, name: *u8) -> s32 #foreign libgit2;

/**
* Write the contents of the packfile to an in-memory buffer
*
* The contents of the buffer will become a valid packfile, even though there
* will be no attached index
*
* @param buf Buffer where to write the packfile
* @param pb The packbuilder
* @return 0 or an error code
*/
git_packbuilder_write_buf :: (buf: *git_buf, pb: *git_packbuilder) -> s32 #foreign libgit2;

/**
* Write the new pack and corresponding index file to path.
*
* @param pb The packbuilder
* @param path Path to the directory where the packfile and index should be stored, or NULL for default location
* @param mode permissions to use creating a packfile or 0 for defaults
* @param progress_cb function to call with progress information from the indexer (optional)
* @param progress_cb_payload payload for the progress callback (optional)
*
* @return 0 or an error code
*/
git_packbuilder_write :: (pb: *git_packbuilder, path: *u8, mode: u32, progress_cb: git_indexer_progress_cb, progress_cb_payload: *void) -> s32 #foreign libgit2;

/**
* Get the packfile's hash
*
* A packfile's name is derived from the sorted hashing of all object
* names. This is only correct after the packfile has been written.
*
* @deprecated use git_packbuilder_name
* @param pb The packbuilder object
* @return 0 or an error code
*/
git_packbuilder_hash :: (pb: *git_packbuilder) -> *git_oid #foreign libgit2;

/**
* Get the unique name for the resulting packfile.
*
* The packfile's name is derived from the packfile's content.
* This is only correct after the packfile has been written.
*
* @param pb the packbuilder instance
* @return a NUL terminated string for the packfile name
*/
git_packbuilder_name :: (pb: *git_packbuilder) -> *u8 #foreign libgit2;

/**
* Callback used to iterate over packed objects
*
* @see git_packbuilder_foreach
*
* @param buf A pointer to the object's data
* @param size The size of the underlying object
* @param payload Payload passed to git_packbuilder_foreach
* @return non-zero to terminate the iteration
*/
git_packbuilder_foreach_cb :: #type (buf: *void, size: u64, payload: *void) -> s32 #c_call;

/**
* Create the new pack and pass each object to the callback
*
* @param pb the packbuilder
* @param cb the callback to call with each packed object's buffer
* @param payload the callback's data
* @return 0 or an error code
*/
git_packbuilder_foreach :: (pb: *git_packbuilder, cb: git_packbuilder_foreach_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Get the total number of objects the packbuilder will write out
*
* @param pb the packbuilder
* @return the number of objects in the packfile
*/
git_packbuilder_object_count :: (pb: *git_packbuilder) -> u64 #foreign libgit2;

/**
* Get the number of objects the packbuilder has already written out
*
* @param pb the packbuilder
* @return the number of objects which have already been written
*/
git_packbuilder_written :: (pb: *git_packbuilder) -> u64 #foreign libgit2;

/**
* Packbuilder progress notification function.
*
* @param stage the stage of the packbuilder
* @param current the current object
* @param total the total number of objects
* @param payload the callback payload
* @return 0 on success or an error code
*/
git_packbuilder_progress :: #type (stage: s32, current: u32, total: u32, payload: *void) -> s32 #c_call;

/**
* Set the callbacks for a packbuilder
*
* @param pb The packbuilder object
* @param progress_cb Function to call with progress information during
* pack building. Be aware that this is called inline with pack building
* operations, so performance may be affected.
* When progress_cb returns an error, the pack building process will be
* aborted and the error will be returned from the invoked function.
* `pb` must then be freed.
* @param progress_cb_payload Payload for progress callback.
* @return 0 or an error code
*/
git_packbuilder_set_callbacks :: (pb: *git_packbuilder, progress_cb: git_packbuilder_progress, progress_cb_payload: *void) -> s32 #foreign libgit2;

/**
* Free the packbuilder and all associated data
*
* @param pb The packbuilder
*/
git_packbuilder_free :: (pb: *git_packbuilder) -> void #foreign libgit2;

/**
* The type of proxy to use.
*/
git_proxy_t :: enum s32 {
    NONE      :: 0;

    AUTO      :: 1;

    SPECIFIED :: 2;
}

/**
* Options for connecting through a proxy
*
* Note that not all types may be supported, depending on the platform
* and compilation options.
*/
git_proxy_options :: struct {
    version:           u32;

    /**
    * The type of proxy to use, by URL, auto-detect.
    */
    type:              git_proxy_t;

    /**
    * The URL of the proxy.
    */
    url:               *u8;

    /**
    * This will be called if the remote host requires
    * authentication in order to connect to it.
    *
    * Returning GIT_PASSTHROUGH will make libgit2 behave as
    * though this field isn't set.
    */
    credentials:       git_credential_acquire_cb;

    /**
    * This will be called to let the user make the final decision of whether
    * to allow the connection to proceed. Returns 0 to allow the connection
    * or a negative value to indicate an error.
    */
    certificate_check: git_transport_certificate_check_cb;

    /**
    * Payload to be provided to the credentials and certificate
    * check callbacks.
    */
    payload:           *void;
}

/**
* Initialize git_proxy_options structure
*
* Initializes a `git_proxy_options` with default values. Equivalent to
* creating an instance with `GIT_PROXY_OPTIONS_INIT`.
*
* @param opts The `git_proxy_options` struct to initialize.
* @param version The struct version; pass `GIT_PROXY_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_proxy_options_init :: (opts: *git_proxy_options, version: u32) -> s32 #foreign libgit2;

/**
* Add a remote with the default fetch refspec to the repository's configuration.
*
* @param out the resulting remote
* @param repo the repository in which to create the remote
* @param name the remote's name
* @param url the remote's url
* @return 0, GIT_EINVALIDSPEC, GIT_EEXISTS or an error code
*/
git_remote_create :: (out: **git_remote, repo: *git_repository, name: *u8, url: *u8) -> s32 #foreign libgit2;

/**
* Remote redirection settings; whether redirects to another host
* are permitted.  By default, git will follow a redirect on the
* initial request (`/info/refs`), but not subsequent requests.
*/
git_remote_redirect_t :: enum s32 {
    NONE    :: 1;

    INITIAL :: 2;

    ALL     :: 4;
}

/**
* Remote creation options flags
*/
git_remote_create_flags :: enum s32 {
    INSTEADOF         :: 1;

    DEFAULT_FETCHSPEC :: 2;
}

/**
* How to handle reference updates.
*/
git_remote_update_flags :: enum s32 {
    FETCHHEAD        :: 1;

    REPORT_UNCHANGED :: 2;
}

/**
* Remote creation options structure
*
* Initialize with `GIT_REMOTE_CREATE_OPTIONS_INIT`. Alternatively, you can
* use `git_remote_create_options_init`.
*
*/
git_remote_create_options :: struct {
    version:    u32;

    /**
    * The repository that should own the remote.
    * Setting this to NULL results in a detached remote.
    */
    repository: *git_repository;

    /**
    * The remote's name.
    * Setting this to NULL results in an in-memory/anonymous remote.
    */
    name:       *u8;

    /** The fetchspec the remote should use. */
    fetchspec:  *u8;

    /** Additional flags for the remote. See git_remote_create_flags. */
    flags:      u32;
}

/**
* Initialize git_remote_create_options structure
*
* Initializes a `git_remote_create_options` with default values. Equivalent to
* creating an instance with `GIT_REMOTE_CREATE_OPTIONS_INIT`.
*
* @param opts The `git_remote_create_options` struct to initialize.
* @param version The struct version; pass `GIT_REMOTE_CREATE_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_remote_create_options_init :: (opts: *git_remote_create_options, version: u32) -> s32 #foreign libgit2;

/**
* Create a remote, with options.
*
* This function allows more fine-grained control over the remote creation.
*
* Passing NULL as the opts argument will result in a detached remote.
*
* @param out the resulting remote
* @param url the remote's url
* @param opts the remote creation options
* @return 0, GIT_EINVALIDSPEC, GIT_EEXISTS or an error code
*/
git_remote_create_with_opts :: (out: **git_remote, url: *u8, opts: *git_remote_create_options) -> s32 #foreign libgit2;

/**
* Add a remote with the provided fetch refspec (or default if NULL) to the repository's
* configuration.
*
* @param out the resulting remote
* @param repo the repository in which to create the remote
* @param name the remote's name
* @param url the remote's url
* @param fetch the remote fetch value
* @return 0, GIT_EINVALIDSPEC, GIT_EEXISTS or an error code
*/
git_remote_create_with_fetchspec :: (out: **git_remote, repo: *git_repository, name: *u8, url: *u8, fetch: *u8) -> s32 #foreign libgit2;

/**
* Create an anonymous remote
*
* Create a remote with the given url in-memory. You can use this when
* you have a URL instead of a remote's name.
*
* @param out pointer to the new remote objects
* @param repo the associated repository
* @param url the remote repository's URL
* @return 0 or an error code
*/
git_remote_create_anonymous :: (out: **git_remote, repo: *git_repository, url: *u8) -> s32 #foreign libgit2;

/**
* Create a remote without a connected local repo
*
* Create a remote with the given url in-memory. You can use this when
* you have a URL instead of a remote's name.
*
* Contrasted with git_remote_create_anonymous, a detached remote
* will not consider any repo configuration values (such as insteadof url
* substitutions).
*
* @param out pointer to the new remote objects
* @param url the remote repository's URL
* @return 0 or an error code
*/
git_remote_create_detached :: (out: **git_remote, url: *u8) -> s32 #foreign libgit2;

/**
* Get the information for a particular remote
*
* The name will be checked for validity.
* See `git_tag_create()` for rules about valid names.
*
* @param out pointer to the new remote object
* @param repo the associated repository
* @param name the remote's name
* @return 0, GIT_ENOTFOUND, GIT_EINVALIDSPEC or an error code
*/
git_remote_lookup :: (out: **git_remote, repo: *git_repository, name: *u8) -> s32 #foreign libgit2;

/**
* Create a copy of an existing remote.  All internal strings are also
* duplicated. Callbacks are not duplicated.
*
* Call `git_remote_free` to free the data.
*
* @param dest pointer where to store the copy
* @param source object to copy
* @return 0 or an error code
*/
git_remote_dup :: (dest: **git_remote, source: *git_remote) -> s32 #foreign libgit2;

/**
* Get the remote's repository
*
* @param remote the remote
* @return a pointer to the repository
*/
git_remote_owner :: (remote: *git_remote) -> *git_repository #foreign libgit2;

/**
* Get the remote's name
*
* @param remote the remote
* @return a pointer to the name or NULL for in-memory remotes
*/
git_remote_name :: (remote: *git_remote) -> *u8 #foreign libgit2;

/**
* Get the remote's url
*
* If url.*.insteadOf has been configured for this URL, it will return
* the modified URL. This function does not consider if a push url has
* been configured for this remote (use `git_remote_pushurl` if needed).
*
* @param remote the remote
* @return a pointer to the url
*/
git_remote_url :: (remote: *git_remote) -> *u8 #foreign libgit2;

/**
* Get the remote's url for pushing.
*
* If url.*.pushInsteadOf has been configured for this URL, it
* will return the modified URL.  If `git_remote_set_instance_pushurl`
* has been called for this remote, then that URL will be returned.
*
* @param remote the remote
* @return a pointer to the url or NULL if no special url for pushing is set
*/
git_remote_pushurl :: (remote: *git_remote) -> *u8 #foreign libgit2;

/**
* Set the remote's url in the configuration
*
* Remote objects already in memory will not be affected. This assumes
* the common case of a single-url remote and will otherwise return an error.
*
* @param repo the repository in which to perform the change
* @param remote the remote's name
* @param url the url to set
* @return 0 or an error value
*/
git_remote_set_url :: (repo: *git_repository, remote: *u8, url: *u8) -> s32 #foreign libgit2;

/**
* Set the remote's url for pushing in the configuration.
*
* Remote objects already in memory will not be affected. This assumes
* the common case of a single-url remote and will otherwise return an error.
*
*
* @param repo the repository in which to perform the change
* @param remote the remote's name
* @param url the url to set
* @return 0, or an error code
*/
git_remote_set_pushurl :: (repo: *git_repository, remote: *u8, url: *u8) -> s32 #foreign libgit2;

/**
* Set the url for this particular url instance.  The URL in the
* configuration will be ignored, and will not be changed.
*
* @param remote the remote's name
* @param url the url to set
* @return 0 or an error value
*/
git_remote_set_instance_url :: (remote: *git_remote, url: *u8) -> s32 #foreign libgit2;

/**
* Set the push url for this particular url instance.  The URL in the
* configuration will be ignored, and will not be changed.
*
* @param remote the remote's name
* @param url the url to set
* @return 0 or an error value
*/
git_remote_set_instance_pushurl :: (remote: *git_remote, url: *u8) -> s32 #foreign libgit2;

/**
* Add a fetch refspec to the remote's configuration
*
* Add the given refspec to the fetch list in the configuration. No
* loaded remote instances will be affected.
*
* @param repo the repository in which to change the configuration
* @param remote the name of the remote to change
* @param refspec the new fetch refspec
* @return 0, GIT_EINVALIDSPEC if refspec is invalid or an error value
*/
git_remote_add_fetch :: (repo: *git_repository, remote: *u8, refspec: *u8) -> s32 #foreign libgit2;

/**
* Get the remote's list of fetch refspecs
*
* The memory is owned by the user and should be freed with
* `git_strarray_free`.
*
* @param array pointer to the array in which to store the strings
* @param remote the remote to query
* @return 0 or an error code.
*/
git_remote_get_fetch_refspecs :: (array: *git_strarray, remote: *git_remote) -> s32 #foreign libgit2;

/**
* Add a push refspec to the remote's configuration
*
* Add the given refspec to the push list in the configuration. No
* loaded remote instances will be affected.
*
* @param repo the repository in which to change the configuration
* @param remote the name of the remote to change
* @param refspec the new push refspec
* @return 0, GIT_EINVALIDSPEC if refspec is invalid or an error value
*/
git_remote_add_push :: (repo: *git_repository, remote: *u8, refspec: *u8) -> s32 #foreign libgit2;

/**
* Get the remote's list of push refspecs
*
* The memory is owned by the user and should be freed with
* `git_strarray_free`.
*
* @param array pointer to the array in which to store the strings
* @param remote the remote to query
* @return 0 or an error code.
*/
git_remote_get_push_refspecs :: (array: *git_strarray, remote: *git_remote) -> s32 #foreign libgit2;

/**
* Get the number of refspecs for a remote
*
* @param remote the remote
* @return the amount of refspecs configured in this remote
*/
git_remote_refspec_count :: (remote: *git_remote) -> u64 #foreign libgit2;

/**
* Get a refspec from the remote
*
* @param remote the remote to query
* @param n the refspec to get
* @return the nth refspec
*/
git_remote_get_refspec :: (remote: *git_remote, n: u64) -> *git_refspec #foreign libgit2;

/**
* Get the remote repository's reference advertisement list
*
* Get the list of references with which the server responds to a new
* connection.
*
* The remote (or more exactly its transport) must have connected to
* the remote repository. This list is available as soon as the
* connection to the remote is initiated and it remains available
* after disconnecting.
*
* The memory belongs to the remote. The pointer will be valid as long
* as a new connection is not initiated, but it is recommended that
* you make a copy in order to make use of the data.
*
* @param out pointer to the array
* @param size the number of remote heads
* @param remote the remote
* @return 0 on success, or an error code
*/
git_remote_ls :: (out: ***git_remote_head, size: *u64, remote: *git_remote) -> s32 #foreign libgit2;

/**
* Check whether the remote is connected
*
* Check whether the remote's underlying transport is connected to the
* remote host.
*
* @param remote the remote
* @return 1 if it's connected, 0 otherwise.
*/
git_remote_connected :: (remote: *git_remote) -> s32 #foreign libgit2;

/**
* Get the remote repository's object format.
*
* The remote (or more exactly its transport) must have connected to
* the remote repository. This format is available as soon as the
* connection to the remote is initiated and stays connected.
*
* @param out the resulting object format type
* @param remote the remote
* @return 0 on success, or an error code
*/
git_remote_oid_type :: (out: *git_oid_t, remote: *git_remote) -> s32 #foreign libgit2;

/**
* Cancel the operation
*
* At certain points in its operation, the network code checks whether
* the operation has been cancelled and if so stops the operation.
*
* @param remote the remote
* @return 0 on success, or an error code
*/
git_remote_stop :: (remote: *git_remote) -> s32 #foreign libgit2;

/**
* Disconnect from the remote
*
* Close the connection to the remote.
*
* @param remote the remote to disconnect from
* @return 0 on success, or an error code
*/
git_remote_disconnect :: (remote: *git_remote) -> s32 #foreign libgit2;

/**
* Free the memory associated with a remote
*
* This also disconnects from the remote, if the connection
* has not been closed yet (using git_remote_disconnect).
*
* @param remote the remote to free
*/
git_remote_free :: (remote: *git_remote) -> void #foreign libgit2;

/**
* Get a list of the configured remotes for a repo
*
* The string array must be freed by the user.
*
* @param out a string array which receives the names of the remotes
* @param repo the repository to query
* @return 0 or an error code
*/
git_remote_list :: (out: *git_strarray, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Argument to the completion callback which tells it which operation
* finished.
*/
git_remote_completion_t :: enum s32 {
    DOWNLOAD :: 0;
    INDEXING :: 1;
    ERROR    :: 2;
}

/**
* Push network progress notification callback.
*
* @param current The number of objects pushed so far
* @param total The total number of objects to push
* @param bytes The number of bytes pushed
* @param payload The user-specified payload callback
* @return 0 or an error code to stop the transfer
*/
git_push_transfer_progress_cb :: #type (current: u32, total: u32, bytes: u64, payload: *void) -> s32 #c_call;

/**
* Represents an update which will be performed on the remote during push
*/
git_push_update :: struct {
    /**
    * The source name of the reference
    */
    src_refname: *u8;

    /**
    * The name of the reference to update on the server
    */
    dst_refname: *u8;

    /**
    * The current target of the reference
    */
    src:         git_oid;

    /**
    * The new target for the reference
    */
    dst:         git_oid;
}

/**
* Callback used to inform of upcoming updates.
*
* @param updates an array containing the updates which will be sent
* as commands to the destination.
* @param len number of elements in `updates`
* @param payload Payload provided by the caller
* @return 0 or an error code to stop the push
*/
git_push_negotiation :: #type (updates: **git_push_update, len: u64, payload: *void) -> s32 #c_call;

/**
* Callback used to inform of the update status from the remote.
*
* Called for each updated reference on push. If `status` is
* not `NULL`, the update was rejected by the remote server
* and `status` contains the reason given.
*
* @param refname refname specifying to the remote ref
* @param status status message sent from the remote
* @param data data provided by the caller
* @return 0 on success, otherwise an error
*/
git_push_update_reference_cb :: #type (refname: *u8, status: *u8, data: *void) -> s32 #c_call;

/**
* Callback to resolve URLs before connecting to remote
*
* If you return GIT_PASSTHROUGH, you don't need to write anything to
* url_resolved.
*
* @param url_resolved The buffer to write the resolved URL to
* @param url The URL to resolve
* @param direction GIT_DIRECTION_FETCH or GIT_DIRECTION_PUSH
* @param payload Payload provided by the caller
* @return 0 on success, GIT_PASSTHROUGH or an error
* @deprecated Use `git_remote_set_instance_url`
*/
git_url_resolve_cb :: #type (url_resolved: *git_buf, url: *u8, direction: s32, payload: *void) -> s32 #c_call;

/**
* Callback invoked immediately before we attempt to connect to the
* given url.  Callers may change the URL before the connection by
* calling `git_remote_set_instance_url` in the callback.
*
* @param remote The remote to be connected
* @param direction GIT_DIRECTION_FETCH or GIT_DIRECTION_PUSH
* @param payload Payload provided by the caller
* @return 0 on success, or an error
*/
git_remote_ready_cb :: #type (remote: *git_remote, direction: s32, payload: *void) -> s32 #c_call;

/**
* The callback settings structure
*
* Set the callbacks to be called by the remote when informing the user
* about the progress of the network operations.
*/
git_remote_callbacks :: struct {
    version:                u32; /**< The version */

    /**
    * Textual progress from the remote. Text send over the
    * progress side-band will be passed to this function (this is
    * the 'counting objects' output).
    */
    sideband_progress:      git_transport_message_cb;

    /**
    * Completion is called when different parts of the download
    * process are done (currently unused).
    */
    completion:             #type (type: git_remote_completion_t, data: *void) -> s32 #c_call;

    /**
    * This will be called if the remote host requires
    * authentication in order to connect to it.
    *
    * Returning GIT_PASSTHROUGH will make libgit2 behave as
    * though this field isn't set.
    */
    credentials:            git_credential_acquire_cb;

    /**
    * This will be called to let the user make the final decision of whether
    * to allow the connection to proceed. Returns 0 to allow the connection
    * or a negative value to indicate an error.
    */
    certificate_check:      git_transport_certificate_check_cb;

    /**
    * During the download of new data, this will be regularly
    * called with the current count of progress done by the
    * indexer.
    */
    transfer_progress:      git_indexer_progress_cb;

    /**
    * Deprecated callback for reference updates, callers should
    * set `update_refs` instead. This is retained for backward
    * compatibility; if you specify both `update_refs` and
    * `update_tips`, then only the `update_refs` function will
    * be called.
    *
    * @deprecated the `update_refs` callback in this structure
    * should be preferred
    */
    update_tips:            #type (refname: *u8, a: *git_oid, b: *git_oid, data: *void) -> s32 #c_call;

    /**
    * Function to call with progress information during pack
    * building. Be aware that this is called inline with pack
    * building operations, so performance may be affected.
    */
    pack_progress:          git_packbuilder_progress;

    /**
    * Function to call with progress information during the
    * upload portion of a push. Be aware that this is called
    * inline with pack building operations, so performance may be
    * affected.
    */
    push_transfer_progress: git_push_transfer_progress_cb;

    /**
    * See documentation of git_push_update_reference_cb
    */
    push_update_reference:  git_push_update_reference_cb;

    /**
    * Called once between the negotiation step and the upload. It
    * provides information about what updates will be performed.
    */
    push_negotiation:       git_push_negotiation;

    /**
    * Create the transport to use for this operation. Leave NULL
    * to auto-detect.
    */
    transport:              git_transport_cb;

    /**
    * Callback when the remote is ready to connect.
    */
    remote_ready:           git_remote_ready_cb;

    /**
    * This will be passed to each of the callbacks in this struct
    * as the last parameter.
    */
    payload:                *void;

    /**
    * Resolve URL before connecting to remote.
    * The returned URL will be used to connect to the remote instead.
    *
    * This callback is deprecated; users should use
    * git_remote_ready_cb and configure the instance URL instead.
    */
    resolve_url:            git_url_resolve_cb;

    /**
    * Each time a reference is updated locally, this function
    * will be called with information about it. This should be
    * preferred over the `update_tips` callback in this
    * structure.
    */
    update_refs:            #type (refname: *u8, a: *git_oid, b: *git_oid, spec: *git_refspec, data: *void) -> s32 #c_call;
}

/**
* Initializes a `git_remote_callbacks` with default values. Equivalent to
* creating an instance with GIT_REMOTE_CALLBACKS_INIT.
*
* @param opts the `git_remote_callbacks` struct to initialize
* @param version Version of struct; pass `GIT_REMOTE_CALLBACKS_VERSION`
* @return Zero on success; -1 on failure.
*/
git_remote_init_callbacks :: (opts: *git_remote_callbacks, version: u32) -> s32 #foreign libgit2;

/** Acceptable prune settings when fetching */
git_fetch_prune_t :: enum s32 {
    PRUNE_UNSPECIFIED :: 0;

    PRUNE             :: 1;

    NO_PRUNE          :: 2;
}

/**
* Automatic tag following option
*
* Lets us select the --tags option to use.
*/
git_remote_autotag_option_t :: enum s32 {
    UNSPECIFIED :: 0;

    AUTO        :: 1;

    NONE        :: 2;

    ALL         :: 3;
}

/** Constants for fetch depth (shallowness of fetch). */
git_fetch_depth_t :: enum s32 {
    FULL      :: 0;

    UNSHALLOW :: 2147483647;
}

/**
* Fetch options structure.
*
* Zero out for defaults.  Initialize with `GIT_FETCH_OPTIONS_INIT` macro to
* correctly set the `version` field.  E.g.
*
*		git_fetch_options opts = GIT_FETCH_OPTIONS_INIT;
*/
git_fetch_options :: struct {
    version:          s32;

    /**
    * Callbacks to use for this fetch operation
    */
    callbacks:        git_remote_callbacks;

    /**
    * Whether to perform a prune after the fetch
    */
    prune:            git_fetch_prune_t;

    /**
    * How to handle reference updates; see `git_remote_update_flags`.
    */
    update_fetchhead: u32;

    /**
    * Determines how to behave regarding tags on the remote, such
    * as auto-downloading tags for objects we're downloading or
    * downloading all of them.
    *
    * The default is to auto-follow tags.
    */
    download_tags:    git_remote_autotag_option_t;

    /**
    * Proxy options to use, by default no proxy is used.
    */
    proxy_opts:       git_proxy_options;

    /**
    * Depth of the fetch to perform, or `GIT_FETCH_DEPTH_FULL`
    * (or `0`) for full history, or `GIT_FETCH_DEPTH_UNSHALLOW`
    * to "unshallow" a shallow repository.
    *
    * The default is full (`GIT_FETCH_DEPTH_FULL` or `0`).
    */
    depth:            s32;

    /**
    * Whether to allow off-site redirects.  If this is not
    * specified, the `http.followRedirects` configuration setting
    * will be consulted.
    */
    follow_redirects: git_remote_redirect_t;

    /**
    * Extra headers for this fetch operation
    */
    custom_headers:   git_strarray;
}

/**
* Initialize git_fetch_options structure
*
* Initializes a `git_fetch_options` with default values. Equivalent to
* creating an instance with `GIT_FETCH_OPTIONS_INIT`.
*
* @param opts The `git_fetch_options` struct to initialize.
* @param version The struct version; pass `GIT_FETCH_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_fetch_options_init :: (opts: *git_fetch_options, version: u32) -> s32 #foreign libgit2;

/**
* Controls the behavior of a git_push object.
*/
git_push_options :: struct {
    version:             u32;

    /**
    * If the transport being used to push to the remote requires the creation
    * of a pack file, this controls the number of worker threads used by
    * the packbuilder when creating that pack file to be sent to the remote.
    *
    * If set to 0, the packbuilder will auto-detect the number of threads
    * to create. The default value is 1.
    */
    pb_parallelism:      u32;

    /**
    * Callbacks to use for this push operation
    */
    callbacks:           git_remote_callbacks;

    /**
    * Proxy options to use, by default no proxy is used.
    */
    proxy_opts:          git_proxy_options;

    /**
    * Whether to allow off-site redirects.  If this is not
    * specified, the `http.followRedirects` configuration setting
    * will be consulted.
    */
    follow_redirects:    git_remote_redirect_t;

    /**
    * Extra headers for this push operation
    */
    custom_headers:      git_strarray;

    /**
    * "Push options" to deliver to the remote.
    */
    remote_push_options: git_strarray;
}

/**
* Initialize git_push_options structure
*
* Initializes a `git_push_options` with default values. Equivalent to
* creating an instance with `GIT_PUSH_OPTIONS_INIT`.
*
* @param opts The `git_push_options` struct to initialize.
* @param version The struct version; pass `GIT_PUSH_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_push_options_init :: (opts: *git_push_options, version: u32) -> s32 #foreign libgit2;

/**
* Remote creation options structure
*
* Initialize with `GIT_REMOTE_CREATE_OPTIONS_INIT`. Alternatively, you can
* use `git_remote_create_options_init`.
*
*/
git_remote_connect_options :: struct {
    version:          u32;

    /** Callbacks to use for this connection */
    callbacks:        git_remote_callbacks;

    /** HTTP Proxy settings */
    proxy_opts:       git_proxy_options;

    /**
    * Whether to allow off-site redirects.  If this is not
    * specified, the `http.followRedirects` configuration setting
    * will be consulted.
    */
    follow_redirects: git_remote_redirect_t;

    /** Extra HTTP headers to use in this connection */
    custom_headers:   git_strarray;
}

/**
* Initialize git_remote_connect_options structure.
*
* Initializes a `git_remote_connect_options` with default values.
* Equivalent to creating an instance with
* `GIT_REMOTE_CONNECT_OPTIONS_INIT`.
*
* @param opts The `git_remote_connect_options` struct to initialize.
* @param version The struct version; pass `GIT_REMOTE_CONNECT_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_remote_connect_options_init :: (opts: *git_remote_connect_options, version: u32) -> s32 #foreign libgit2;

/**
* Open a connection to a remote.
*
* The transport is selected based on the URL; the direction argument
* is due to a limitation of the git protocol which starts up a
* specific binary which can only do the one or the other.
*
* @param remote the remote to connect to
* @param direction GIT_DIRECTION_FETCH if you want to fetch or
* GIT_DIRECTION_PUSH if you want to push
* @param callbacks the callbacks to use for this connection
* @param proxy_opts proxy settings
* @param custom_headers extra HTTP headers to use in this connection
* @return 0 or an error code
*/
git_remote_connect :: (remote: *git_remote, direction: git_direction, callbacks: *git_remote_callbacks, proxy_opts: *git_proxy_options, custom_headers: *git_strarray) -> s32 #foreign libgit2;

/**
* Open a connection to a remote with extended options.
*
* The transport is selected based on the URL; the direction argument
* is due to a limitation of the git protocol which starts up a
* specific binary which can only do the one or the other.
*
* The given options structure will form the defaults for connection
* options and callback setup.  Callers may override these defaults
* by specifying `git_fetch_options` or `git_push_options` in
* subsequent calls.
*
* @param remote the remote to connect to
* @param direction GIT_DIRECTION_FETCH if you want to fetch or
* GIT_DIRECTION_PUSH if you want to push
* @param opts the remote connection options
* @return 0 or an error code
*/
git_remote_connect_ext :: (remote: *git_remote, direction: git_direction, opts: *git_remote_connect_options) -> s32 #foreign libgit2;

/**
* Download and index the packfile.
*
* Connect to the remote if it hasn't been done yet, negotiate with
* the remote git which objects are missing, download and index the
* packfile.
*
* The .idx file will be created and both it and the packfile with be
* renamed to their final name.
*
* If options are specified and this remote is already connected then
* the existing remote connection options will be discarded and the
* remote will now use the new options.
*
* @param remote the remote
* @param refspecs the refspecs to use for this negotiation and
* download. Use NULL or an empty array to use the base refspecs
* @param opts the options to use for this fetch or NULL
* @return 0 or an error code
*/
git_remote_download :: (remote: *git_remote, refspecs: *git_strarray, opts: *git_fetch_options) -> s32 #foreign libgit2;

/**
* Create a packfile and send it to the server
*
* Connect to the remote if it hasn't been done yet, negotiate with
* the remote git which objects are missing, create a packfile with
* the missing objects and send it.
*
* If options are specified and this remote is already connected then
* the existing remote connection options will be discarded and the
* remote will now use the new options.
*
* @param remote the remote
* @param refspecs the refspecs to use for this negotiation and
* upload. Use NULL or an empty array to use the base refspecs
* @param opts the options to use for this push
* @return 0 or an error code
*/
git_remote_upload :: (remote: *git_remote, refspecs: *git_strarray, opts: *git_push_options) -> s32 #foreign libgit2;

/**
* Update the tips to the new state.
*
* If callbacks are not specified then the callbacks specified to
* `git_remote_connect` will be used (if it was called).
*
* @param remote the remote to update
* @param callbacks  pointer to the callback structure to use or NULL
* @param update_flags the git_remote_update_flags for these tips.
* @param download_tags what the behaviour for downloading tags is for this fetch. This is
* ignored for push. This must be the same value passed to `git_remote_download()`.
* @param reflog_message The message to insert into the reflogs. If
* NULL and fetching, the default is "fetch <name>", where <name> is
* the name of the remote (or its url, for in-memory remotes). This
* parameter is ignored when pushing.
* @return 0 or an error code
*/
git_remote_update_tips :: (remote: *git_remote, callbacks: *git_remote_callbacks, update_flags: u32, download_tags: git_remote_autotag_option_t, reflog_message: *u8) -> s32 #foreign libgit2;

/**
* Download new data and update tips.
*
* Convenience function to connect to a remote, download the data,
* disconnect and update the remote-tracking branches.
*
* If options are specified and this remote is already connected then
* the existing remote connection options will be discarded and the
* remote will now use the new options.
*
* @param remote the remote to fetch from
* @param refspecs the refspecs to use for this fetch. Pass NULL or an
*                 empty array to use the base refspecs.
* @param opts options to use for this fetch or NULL
* @param reflog_message The message to insert into the reflogs. If NULL, the
*								 default is "fetch"
* @return 0 or an error code
*/
git_remote_fetch :: (remote: *git_remote, refspecs: *git_strarray, opts: *git_fetch_options, reflog_message: *u8) -> s32 #foreign libgit2;

/**
* Prune tracking refs that are no longer present on remote.
*
* If callbacks are not specified then the callbacks specified to
* `git_remote_connect` will be used (if it was called).
*
* @param remote the remote to prune
* @param callbacks callbacks to use for this prune
* @return 0 or an error code
*/
git_remote_prune :: (remote: *git_remote, callbacks: *git_remote_callbacks) -> s32 #foreign libgit2;

/**
* Perform a push.
*
* If options are specified and this remote is already connected then
* the existing remote connection options will be discarded and the
* remote will now use the new options.
*
* @param remote the remote to push to
* @param refspecs the refspecs to use for pushing. If NULL or an empty
*                 array, the configured refspecs will be used
* @param opts options to use for this push
* @return 0 or an error code.
*/
git_remote_push :: (remote: *git_remote, refspecs: *git_strarray, opts: *git_push_options) -> s32 #foreign libgit2;

/**
* Get the statistics structure that is filled in by the fetch operation.
*
* @param remote the remote to get statistics for
* @return the git_indexer_progress for the remote
*/
git_remote_stats :: (remote: *git_remote) -> *git_indexer_progress #foreign libgit2;

/**
* Retrieve the tag auto-follow setting
*
* @param remote the remote to query
* @return the auto-follow setting
*/
git_remote_autotag :: (remote: *git_remote) -> git_remote_autotag_option_t #foreign libgit2;

/**
* Set the remote's tag following setting.
*
* The change will be made in the configuration. No loaded remotes
* will be affected.
*
* @param repo the repository in which to make the change
* @param remote the name of the remote
* @param value the new value to take.
* @return 0, or an error code.
*/
git_remote_set_autotag :: (repo: *git_repository, remote: *u8, value: git_remote_autotag_option_t) -> s32 #foreign libgit2;

/**
* Retrieve the ref-prune setting
*
* @param remote the remote to query
* @return the ref-prune setting
*/
git_remote_prune_refs :: (remote: *git_remote) -> s32 #foreign libgit2;

/**
* Give the remote a new name
*
* All remote-tracking branches and configuration settings
* for the remote are updated.
*
* The new name will be checked for validity.
* See `git_tag_create()` for rules about valid names.
*
* No loaded instances of a the remote with the old name will change
* their name or their list of refspecs.
*
* @param problems non-default refspecs cannot be renamed and will be
* stored here for further processing by the caller. Always free this
* strarray on successful return.
* @param repo the repository in which to rename
* @param name the current name of the remote
* @param new_name the new name the remote should bear
* @return 0, GIT_EINVALIDSPEC, GIT_EEXISTS or an error code
*/
git_remote_rename :: (problems: *git_strarray, repo: *git_repository, name: *u8, new_name: *u8) -> s32 #foreign libgit2;

/**
* Ensure the remote name is well-formed.
*
* @param valid output pointer to set with validity of given remote name
* @param remote_name name to be checked.
* @return 0 on success or an error code
*/
git_remote_name_is_valid :: (valid: *s32, remote_name: *u8) -> s32 #foreign libgit2;

/**
* Delete an existing persisted remote.
*
* All remote-tracking branches and configuration settings
* for the remote will be removed.
*
* @param repo the repository in which to act
* @param name the name of the remote to delete
* @return 0 on success, or an error code.
*/
git_remote_delete :: (repo: *git_repository, name: *u8) -> s32 #foreign libgit2;

/**
* Retrieve the name of the remote's default branch
*
* The default branch of a repository is the branch which HEAD points
* to. If the remote does not support reporting this information
* directly, it performs the guess as git does; that is, if there are
* multiple branches which point to the same commit, the first one is
* chosen. If the master branch is a candidate, it wins.
*
* This function must only be called after connecting.
*
* @param out the buffer in which to store the reference name
* @param remote the remote
* @return 0, GIT_ENOTFOUND if the remote does not have any references
* or none of them point to HEAD's commit, or an error message.
*/
git_remote_default_branch :: (out: *git_buf, remote: *git_remote) -> s32 #foreign libgit2;

/**
* Options for bypassing the git-aware transport on clone. Bypassing
* it means that instead of a fetch, libgit2 will copy the object
* database directory instead of figuring out what it needs, which is
* faster. If possible, it will hardlink the files to save space.
*/
git_clone_local_t :: enum s32 {
    LOCAL_AUTO     :: 0;

    LOCAL          :: 1;

    NO_LOCAL       :: 2;

    LOCAL_NO_LINKS :: 3;
}

/**
* The signature of a function matching git_remote_create, with an additional
* void* as a callback payload.
*
* Callers of git_clone may provide a function matching this signature to override
* the remote creation and customization process during a clone operation.
*
* @param[out] out the resulting remote
* @param repo the repository in which to create the remote
* @param name the remote's name
* @param url the remote's url
* @param payload an opaque payload
* @return 0, GIT_EINVALIDSPEC, GIT_EEXISTS or an error code
*/
git_remote_create_cb :: #type (out: **git_remote, repo: *git_repository, name: *u8, url: *u8, payload: *void) -> s32 #c_call;

/**
* The signature of a function matching git_repository_init, with an
* additional void * as callback payload.
*
* Callers of git_clone my provide a function matching this signature
* to override the repository creation and customization process
* during a clone operation.
*
* @param[out] out the resulting repository
* @param path path in which to create the repository
* @param bare whether the repository is bare. This is the value from the clone options
* @param payload payload specified by the options
* @return 0, or a negative value to indicate error
*/
git_repository_create_cb :: #type (out: **git_repository, path: *u8, bare: s32, payload: *void) -> s32 #c_call;

/**
* Clone options structure
*
* Initialize with `GIT_CLONE_OPTIONS_INIT`. Alternatively, you can
* use `git_clone_options_init`.
*
* @options[version] GIT_CLONE_OPTIONS_VERSION
* @options[init_macro] GIT_CLONE_OPTIONS_INIT
* @options[init_function] git_clone_options_init
*/
git_clone_options :: struct {
    version:               u32;

    /**
    * These options are passed to the checkout step. To disable
    * checkout, set the `checkout_strategy` to `GIT_CHECKOUT_NONE`
    * or `GIT_CHECKOUT_DRY_RUN`.
    */
    checkout_opts:         git_checkout_options;

    /**
    * Options which control the fetch, including callbacks.
    *
    * The callbacks are used for reporting fetch progress, and for acquiring
    * credentials in the event they are needed.
    */
    fetch_opts:            git_fetch_options;

    /**
    * Set to zero (false) to create a standard repo, or non-zero
    * for a bare repo
    */
    bare:                  s32;

    /**
    * Whether to use a fetch or copy the object database.
    */
    local:                 git_clone_local_t;

    /**
    * The name of the branch to checkout. NULL means use the
    * remote's default branch.
    */
    checkout_branch:       *u8;

    /**
    * A callback used to create the new repository into which to
    * clone. If NULL, the 'bare' field will be used to determine
    * whether to create a bare repository.
    */
    repository_cb:         git_repository_create_cb;

    /**
    * An opaque payload to pass to the git_repository creation callback.
    * This parameter is ignored unless repository_cb is non-NULL.
    */
    repository_cb_payload: *void;

    /**
    * A callback used to create the git_remote, prior to its being
    * used to perform the clone operation. See the documentation for
    * git_remote_create_cb for details. This parameter may be NULL,
    * indicating that git_clone should provide default behavior.
    */
    remote_cb:             git_remote_create_cb;

    /**
    * An opaque payload to pass to the git_remote creation callback.
    * This parameter is ignored unless remote_cb is non-NULL.
    */
    remote_cb_payload:     *void;
}

/**
* Initialize git_clone_options structure
*
* Initializes a `git_clone_options` with default values. Equivalent to creating
* an instance with GIT_CLONE_OPTIONS_INIT.
*
* @param opts The `git_clone_options` struct to initialize.
* @param version The struct version; pass `GIT_CLONE_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_clone_options_init :: (opts: *git_clone_options, version: u32) -> s32 #foreign libgit2;

/**
* Clone a remote repository.
*
* By default this creates its repository and initial remote to match
* git's defaults. You can use the options in the callback to
* customize how these are created.
*
* Note that the libgit2 library _must_ be initialized using
* `git_libgit2_init` before any APIs can be called, including
* this one.
*
* @param[out] out pointer that will receive the resulting repository object
* @param url the remote repository to clone
* @param local_path local directory to clone to
* @param options configuration options for the clone.  If NULL, the
*        function works as though GIT_OPTIONS_INIT were passed.
* @return 0 on success, any non-zero return value from a callback
*         function, or a negative value to indicate an error (use
*         `git_error_last` for a detailed error message)
*/
git_clone :: (out: **git_repository, url: *u8, local_path: *u8, options: *git_clone_options) -> s32 #foreign libgit2;

/**
* Priority level of a config file.
*
* These priority levels correspond to the natural escalation logic
* (from higher to lower) when reading or searching for config entries
* in git.git. Meaning that for the same key, the configuration in
* the local configuration is preferred over the configuration in
* the system configuration file.
*
* Callers can add their own custom configuration, beginning at the
* `GIT_CONFIG_LEVEL_APP` level.
*
* Writes, by default, occur in the highest priority level backend
* that is writable. This ordering can be overridden with
* `git_config_set_writeorder`.
*
* git_config_open_default() and git_repository_config() honor those
* priority levels as well.
*
* @see git_config_open_default
* @see git_repository_config
*/
git_config_level_t :: enum s32 {
    LEVEL_PROGRAMDATA :: 1;

    LEVEL_SYSTEM      :: 2;

    LEVEL_XDG         :: 3;

    LEVEL_GLOBAL      :: 4;

    LEVEL_LOCAL       :: 5;

    LEVEL_WORKTREE    :: 6;

    LEVEL_APP         :: 7;

    HIGHEST_LEVEL     :: -1;
}

/**
* An entry in a configuration file
*/
git_config_entry :: struct {
    /** Name of the configuration entry (normalized). */
    name:          *u8;

    /** Literal (string) value of the entry. */
    value:         *u8;

    /** The type of backend that this entry exists in (eg, "file"). */
    backend_type:  *u8;

    /**
    * The path to the origin of this entry. For config files, this is
    * the path to the file.
    */
    origin_path:   *u8;

    /** Depth of includes where this variable was found. */
    include_depth: u32;

    /** Configuration level for the file this was found in. */
    level:         git_config_level_t;
}

/**
* Free a config entry.
*
* @param entry The entry to free.
*/
git_config_entry_free :: (entry: *git_config_entry) -> void #foreign libgit2;

/**
* A config enumeration callback.
*
* @param entry the entry currently being enumerated
* @param payload a user-specified pointer
* @return non-zero to terminate the iteration.
*/
git_config_foreach_cb :: #type (entry: *git_config_entry, payload: *void) -> s32 #c_call;

git_config_iterator :: struct {}

/**
* Config var type
*/
git_configmap_t :: enum s32 {
    FALSE  :: 0;
    TRUE   :: 1;
    INT32  :: 2;
    STRING :: 3;
}

/**
* Mapping from config variables to values.
*/
git_configmap :: struct {
    type:      git_configmap_t;
    str_match: *u8;
    map_value: s32;
}

/**
* Locate the path to the global configuration file
*
* The user or global configuration file is usually
* located in `$HOME/.gitconfig`.
*
* This method will try to guess the full path to that
* file, if the file exists. The returned path
* may be used on any `git_config` call to load the
* global configuration file.
*
* This method will not guess the path to the xdg compatible
* config file (`.config/git/config`).
*
* @param out Pointer to a user-allocated git_buf in which to store the path
* @return 0 if a global configuration file has been found. Its path will be stored in `out`.
*/
git_config_find_global :: (out: *git_buf) -> s32 #foreign libgit2;

/**
* Locate the path to the global xdg compatible configuration file
*
* The xdg compatible configuration file is usually
* located in `$HOME/.config/git/config`.
*
* This method will try to guess the full path to that
* file, if the file exists. The returned path
* may be used on any `git_config` call to load the
* xdg compatible configuration file.
*
* @param out Pointer to a user-allocated git_buf in which to store the path
* @return 0 if a xdg compatible configuration file has been
*	found. Its path will be stored in `out`.
*/
git_config_find_xdg :: (out: *git_buf) -> s32 #foreign libgit2;

/**
* Locate the path to the system configuration file
*
* If `/etc/gitconfig` doesn't exist, it will look for
* `%PROGRAMFILES%\Git\etc\gitconfig`.
*
* @param out Pointer to a user-allocated git_buf in which to store the path
* @return 0 if a system configuration file has been
*	found. Its path will be stored in `out`.
*/
git_config_find_system :: (out: *git_buf) -> s32 #foreign libgit2;

/**
* Locate the path to the configuration file in ProgramData
*
* Look for the file in `%PROGRAMDATA%\Git\config` used by portable git.
*
* @param out Pointer to a user-allocated git_buf in which to store the path
* @return 0 if a ProgramData configuration file has been
*	found. Its path will be stored in `out`.
*/
git_config_find_programdata :: (out: *git_buf) -> s32 #foreign libgit2;

/**
* Open the global, XDG and system configuration files
*
* Utility wrapper that finds the global, XDG and system configuration files
* and opens them into a single prioritized config object that can be
* used when accessing default config data outside a repository.
*
* @param out Pointer to store the config instance
* @return 0 or an error code
*/
git_config_open_default :: (out: **git_config) -> s32 #foreign libgit2;

/**
* Allocate a new configuration object
*
* This object is empty, so you have to add a file to it before you
* can do anything with it.
*
* @param out pointer to the new configuration
* @return 0 or an error code
*/
git_config_new :: (out: **git_config) -> s32 #foreign libgit2;

/**
* Add an on-disk config file instance to an existing config
*
* The on-disk file pointed at by `path` will be opened and
* parsed; it's expected to be a native Git config file following
* the default Git config syntax (see man git-config).
*
* If the file does not exist, the file will still be added and it
* will be created the first time we write to it.
*
* Note that the configuration object will free the file
* automatically.
*
* Further queries on this config object will access each
* of the config file instances in order (instances with
* a higher priority level will be accessed first).
*
* @param cfg the configuration to add the file to
* @param path path to the configuration file to add
* @param level the priority level of the backend
* @param repo optional repository to allow parsing of
*  conditional includes
* @param force replace config file at the given priority level
* @return 0 on success, GIT_EEXISTS when adding more than one file
*  for a given priority level (and force_replace set to 0),
*  GIT_ENOTFOUND when the file doesn't exist or error code
*/
git_config_add_file_ondisk :: (cfg: *git_config, path: *u8, level: git_config_level_t, repo: *git_repository, force: s32) -> s32 #foreign libgit2;

/**
* Create a new config instance containing a single on-disk file
*
* This method is a simple utility wrapper for the following sequence
* of calls:
*	- git_config_new
*	- git_config_add_file_ondisk
*
* @param out The configuration instance to create
* @param path Path to the on-disk file to open
* @return 0 on success, or an error code
*/
git_config_open_ondisk :: (out: **git_config, path: *u8) -> s32 #foreign libgit2;

/**
* Build a single-level focused config object from a multi-level one.
*
* The returned config object can be used to perform get/set/delete operations
* on a single specific level.
*
* Getting several times the same level from the same parent multi-level config
* will return different config instances, but containing the same config_file
* instance.
*
* @param out The configuration instance to create
* @param parent Multi-level config to search for the given level
* @param level Configuration level to search for
* @return 0, GIT_ENOTFOUND if the passed level cannot be found in the
* multi-level parent config, or an error code
*/
git_config_open_level :: (out: **git_config, parent: *git_config, level: git_config_level_t) -> s32 #foreign libgit2;

/**
* Open the global/XDG configuration file according to git's rules
*
* Git allows you to store your global configuration at
* `$HOME/.gitconfig` or `$XDG_CONFIG_HOME/git/config`. For backwards
* compatibility, the XDG file shouldn't be used unless the use has
* created it explicitly. With this function you'll open the correct
* one to write to.
*
* @param out pointer in which to store the config object
* @param config the config object in which to look
* @return 0 or an error code.
*/
git_config_open_global :: (out: **git_config, config: *git_config) -> s32 #foreign libgit2;

/**
* Set the write order for configuration backends. By default, the
* write ordering does not match the read ordering; for example, the
* worktree configuration is a high-priority for reading, but is not
* written to unless explicitly chosen.
*
* @param cfg the configuration to change write order of
* @param levels the ordering of levels for writing
* @param len the length of the levels array
* @return 0 or an error code
*/
git_config_set_writeorder :: (cfg: *git_config, levels: *git_config_level_t, len: u64) -> s32 #foreign libgit2;

/**
* Create a snapshot of the configuration
*
* Create a snapshot of the current state of a configuration, which
* allows you to look into a consistent view of the configuration for
* looking up complex values (e.g. a remote, submodule).
*
* The string returned when querying such a config object is valid
* until it is freed.
*
* @param out pointer in which to store the snapshot config object
* @param config configuration to snapshot
* @return 0 or an error code
*/
git_config_snapshot :: (out: **git_config, config: *git_config) -> s32 #foreign libgit2;

/**
* Free the configuration and its associated memory and files
*
* @param cfg the configuration to free
*/
git_config_free :: (cfg: *git_config) -> void #foreign libgit2;

/**
* Get the git_config_entry of a config variable.
*
* Free the git_config_entry after use with `git_config_entry_free()`.
*
* @param out pointer to the variable git_config_entry
* @param cfg where to look for the variable
* @param name the variable's name
* @return 0 or an error code
*/
git_config_get_entry :: (out: **git_config_entry, cfg: *git_config, name: *u8) -> s32 #foreign libgit2;

/**
* Get the value of an integer config variable.
*
* All config files will be looked into, in the order of their
* defined level. A higher level means a higher priority. The
* first occurrence of the variable will be returned here.
*
* @param out pointer to the variable where the value should be stored
* @param cfg where to look for the variable
* @param name the variable's name
* @return 0 or an error code
*/
git_config_get_int32 :: (out: *s32, cfg: *git_config, name: *u8) -> s32 #foreign libgit2;

/**
* Get the value of a long integer config variable.
*
* All config files will be looked into, in the order of their
* defined level. A higher level means a higher priority. The
* first occurrence of the variable will be returned here.
*
* @param out pointer to the variable where the value should be stored
* @param cfg where to look for the variable
* @param name the variable's name
* @return 0 or an error code
*/
git_config_get_int64 :: (out: *s64, cfg: *git_config, name: *u8) -> s32 #foreign libgit2;

/**
* Get the value of a boolean config variable.
*
* This function uses the usual C convention of 0 being false and
* anything else true.
*
* All config files will be looked into, in the order of their
* defined level. A higher level means a higher priority. The
* first occurrence of the variable will be returned here.
*
* @param out pointer to the variable where the value should be stored
* @param cfg where to look for the variable
* @param name the variable's name
* @return 0 or an error code
*/
git_config_get_bool :: (out: *s32, cfg: *git_config, name: *u8) -> s32 #foreign libgit2;

/**
* Get the value of a path config variable.
*
* A leading '~' will be expanded to the global search path (which
* defaults to the user's home directory but can be overridden via
* `git_libgit2_opts()`.
*
* All config files will be looked into, in the order of their
* defined level. A higher level means a higher priority. The
* first occurrence of the variable will be returned here.
*
* @param out the buffer in which to store the result
* @param cfg where to look for the variable
* @param name the variable's name
* @return 0 or an error code
*/
git_config_get_path :: (out: *git_buf, cfg: *git_config, name: *u8) -> s32 #foreign libgit2;

/**
* Get the value of a string config variable.
*
* This function can only be used on snapshot config objects. The
* string is owned by the config and should not be freed by the
* user. The pointer will be valid until the config is freed.
*
* All config files will be looked into, in the order of their
* defined level. A higher level means a higher priority. The
* first occurrence of the variable will be returned here.
*
* @param out pointer to the string
* @param cfg where to look for the variable
* @param name the variable's name
* @return 0 or an error code
*/
git_config_get_string :: (out: **u8, cfg: *git_config, name: *u8) -> s32 #foreign libgit2;

/**
* Get the value of a string config variable.
*
* The value of the config will be copied into the buffer.
*
* All config files will be looked into, in the order of their
* defined level. A higher level means a higher priority. The
* first occurrence of the variable will be returned here.
*
* @param out buffer in which to store the string
* @param cfg where to look for the variable
* @param name the variable's name
* @return 0 or an error code
*/
git_config_get_string_buf :: (out: *git_buf, cfg: *git_config, name: *u8) -> s32 #foreign libgit2;

/**
* Get each value of a multivar in a foreach callback
*
* The callback will be called on each variable found
*
* The regular expression is applied case-sensitively on the normalized form of
* the variable name: the section and variable parts are lower-cased. The
* subsection is left unchanged.
*
* @param cfg where to look for the variable
* @param name the variable's name
* @param regexp regular expression to filter which variables we're
* interested in. Use NULL to indicate all
* @param callback the function to be called on each value of the variable
* @param payload opaque pointer to pass to the callback
* @return 0 or an error code.
*/
git_config_get_multivar_foreach :: (cfg: *git_config, name: *u8, regexp: *u8, callback: git_config_foreach_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Get each value of a multivar
*
* The regular expression is applied case-sensitively on the normalized form of
* the variable name: the section and variable parts are lower-cased. The
* subsection is left unchanged.
*
* @param out pointer to store the iterator
* @param cfg where to look for the variable
* @param name the variable's name
* @param regexp regular expression to filter which variables we're
* interested in. Use NULL to indicate all
* @return 0 or an error code.
*/
git_config_multivar_iterator_new :: (out: **git_config_iterator, cfg: *git_config, name: *u8, regexp: *u8) -> s32 #foreign libgit2;

/**
* Return the current entry and advance the iterator
*
* The pointers returned by this function are valid until the next call
* to `git_config_next` or until the iterator is freed.
*
* @param entry pointer to store the entry
* @param iter the iterator
* @return 0 or an error code. GIT_ITEROVER if the iteration has completed
*/
git_config_next :: (entry: **git_config_entry, iter: *git_config_iterator) -> s32 #foreign libgit2;

/**
* Free a config iterator
*
* @param iter the iterator to free
*/
git_config_iterator_free :: (iter: *git_config_iterator) -> void #foreign libgit2;

/**
* Set the value of an integer config variable in the config file
* with the highest level (usually the local one).
*
* @param cfg where to look for the variable
* @param name the variable's name
* @param value Integer value for the variable
* @return 0 or an error code
*/
git_config_set_int32 :: (cfg: *git_config, name: *u8, value: s32) -> s32 #foreign libgit2;

/**
* Set the value of a long integer config variable in the config file
* with the highest level (usually the local one).
*
* @param cfg where to look for the variable
* @param name the variable's name
* @param value Long integer value for the variable
* @return 0 or an error code
*/
git_config_set_int64 :: (cfg: *git_config, name: *u8, value: s64) -> s32 #foreign libgit2;

/**
* Set the value of a boolean config variable in the config file
* with the highest level (usually the local one).
*
* @param cfg where to look for the variable
* @param name the variable's name
* @param value the value to store
* @return 0 or an error code
*/
git_config_set_bool :: (cfg: *git_config, name: *u8, value: s32) -> s32 #foreign libgit2;

/**
* Set the value of a string config variable in the config file
* with the highest level (usually the local one).
*
* A copy of the string is made and the user is free to use it
* afterwards.
*
* @param cfg where to look for the variable
* @param name the variable's name
* @param value the string to store.
* @return 0 or an error code
*/
git_config_set_string :: (cfg: *git_config, name: *u8, value: *u8) -> s32 #foreign libgit2;

/**
* Set a multivar in the local config file.
*
* The regular expression is applied case-sensitively on the value.
*
* @param cfg where to look for the variable
* @param name the variable's name
* @param regexp a regular expression to indicate which values to replace
* @param value the new value.
* @return 0 or an error code.
*/
git_config_set_multivar :: (cfg: *git_config, name: *u8, regexp: *u8, value: *u8) -> s32 #foreign libgit2;

/**
* Delete a config variable from the config file
* with the highest level (usually the local one).
*
* @param cfg the configuration
* @param name the variable to delete
* @return 0 or an error code.
*/
git_config_delete_entry :: (cfg: *git_config, name: *u8) -> s32 #foreign libgit2;

/**
* Deletes one or several entries from a multivar in the local config file.
*
* The regular expression is applied case-sensitively on the value.
*
* @param cfg where to look for the variables
* @param name the variable's name
* @param regexp a regular expression to indicate which values to delete
*
* @return 0 or an error code
*/
git_config_delete_multivar :: (cfg: *git_config, name: *u8, regexp: *u8) -> s32 #foreign libgit2;

/**
* Perform an operation on each config variable.
*
* The callback receives the normalized name and value of each variable
* in the config backend, and the data pointer passed to this function.
* If the callback returns a non-zero value, the function stops iterating
* and returns that value to the caller.
*
* The pointers passed to the callback are only valid as long as the
* iteration is ongoing.
*
* @param cfg where to get the variables from
* @param callback the function to call on each variable
* @param payload the data to pass to the callback
* @return 0 on success, non-zero callback return value, or error code
*/
git_config_foreach :: (cfg: *git_config, callback: git_config_foreach_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Iterate over all the config variables
*
* Use `git_config_next` to advance the iteration and
* `git_config_iterator_free` when done.
*
* @param out pointer to store the iterator
* @param cfg where to get the variables from
* @return 0 or an error code.
*/
git_config_iterator_new :: (out: **git_config_iterator, cfg: *git_config) -> s32 #foreign libgit2;

/**
* Iterate over all the config variables whose name matches a pattern
*
* Use `git_config_next` to advance the iteration and
* `git_config_iterator_free` when done.
*
* The regular expression is applied case-sensitively on the normalized form of
* the variable name: the section and variable parts are lower-cased. The
* subsection is left unchanged.
*
* @param out pointer to store the iterator
* @param cfg where to ge the variables from
* @param regexp regular expression to match the names
* @return 0 or an error code.
*/
git_config_iterator_glob_new :: (out: **git_config_iterator, cfg: *git_config, regexp: *u8) -> s32 #foreign libgit2;

/**
* Perform an operation on each config variable matching a regular expression.
*
* This behaves like `git_config_foreach` with an additional filter of a
* regular expression that filters which config keys are passed to the
* callback.
*
* The regular expression is applied case-sensitively on the normalized form of
* the variable name: the section and variable parts are lower-cased. The
* subsection is left unchanged.
*
* The regular expression is applied case-sensitively on the normalized form of
* the variable name: the case-insensitive parts are lower-case.
*
* @param cfg where to get the variables from
* @param regexp regular expression to match against config names
* @param callback the function to call on each variable
* @param payload the data to pass to the callback
* @return 0 or the return value of the callback which didn't return 0
*/
git_config_foreach_match :: (cfg: *git_config, regexp: *u8, callback: git_config_foreach_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Query the value of a config variable and return it mapped to
* an integer constant.
*
* This is a helper method to easily map different possible values
* to a variable to integer constants that easily identify them.
*
* A mapping array looks as follows:
*
*	git_configmap autocrlf_mapping[] = {
*		{GIT_CVAR_FALSE, NULL, GIT_AUTO_CRLF_FALSE},
*		{GIT_CVAR_TRUE, NULL, GIT_AUTO_CRLF_TRUE},
*		{GIT_CVAR_STRING, "input", GIT_AUTO_CRLF_INPUT},
*		{GIT_CVAR_STRING, "default", GIT_AUTO_CRLF_DEFAULT}};
*
* On any "false" value for the variable (e.g. "false", "FALSE", "no"), the
* mapping will store `GIT_AUTO_CRLF_FALSE` in the `out` parameter.
*
* The same thing applies for any "true" value such as "true", "yes" or "1", storing
* the `GIT_AUTO_CRLF_TRUE` variable.
*
* Otherwise, if the value matches the string "input" (with case insensitive comparison),
* the given constant will be stored in `out`, and likewise for "default".
*
* If not a single match can be made to store in `out`, an error code will be
* returned.
*
* @param out place to store the result of the mapping
* @param cfg config file to get the variables from
* @param name name of the config variable to lookup
* @param maps array of `git_configmap` objects specifying the possible mappings
* @param map_n number of mapping objects in `maps`
* @return 0 on success, error code otherwise
*/
git_config_get_mapped :: (out: *s32, cfg: *git_config, name: *u8, maps: *git_configmap, map_n: u64) -> s32 #foreign libgit2;

/**
* Maps a string value to an integer constant
*
* @param out place to store the result of the parsing
* @param maps array of `git_configmap` objects specifying the possible mappings
* @param map_n number of mapping objects in `maps`
* @param value value to parse
* @return 0 or an error code.
*/
git_config_lookup_map_value :: (out: *s32, maps: *git_configmap, map_n: u64, value: *u8) -> s32 #foreign libgit2;

/**
* Parse a string value as a bool.
*
* Valid values for true are: 'true', 'yes', 'on', 1 or any
*  number different from 0
* Valid values for false are: 'false', 'no', 'off', 0
*
* @param out place to store the result of the parsing
* @param value value to parse
* @return 0 or an error code.
*/
git_config_parse_bool :: (out: *s32, value: *u8) -> s32 #foreign libgit2;

/**
* Parse a string value as an int32.
*
* An optional value suffix of 'k', 'm', or 'g' will
* cause the value to be multiplied by 1024, 1048576,
* or 1073741824 prior to output.
*
* @param out place to store the result of the parsing
* @param value value to parse
* @return 0 or an error code.
*/
git_config_parse_int32 :: (out: *s32, value: *u8) -> s32 #foreign libgit2;

/**
* Parse a string value as an int64.
*
* An optional value suffix of 'k', 'm', or 'g' will
* cause the value to be multiplied by 1024, 1048576,
* or 1073741824 prior to output.
*
* @param out place to store the result of the parsing
* @param value value to parse
* @return 0 or an error code.
*/
git_config_parse_int64 :: (out: *s64, value: *u8) -> s32 #foreign libgit2;

/**
* Parse a string value as a path.
*
* A leading '~' will be expanded to the global search path (which
* defaults to the user's home directory but can be overridden via
* `git_libgit2_opts()`.
*
* If the value does not begin with a tilde, the input will be
* returned.
*
* @param out placae to store the result of parsing
* @param value the path to evaluate
* @return 0 or an error code.
*/
git_config_parse_path :: (out: *git_buf, value: *u8) -> s32 #foreign libgit2;

/**
* Perform an operation on each config variable in a given config backend,
* matching a regular expression.
*
* This behaves like `git_config_foreach_match` except that only config
* entries from the given backend entry are enumerated.
*
* The regular expression is applied case-sensitively on the normalized form of
* the variable name: the section and variable parts are lower-cased. The
* subsection is left unchanged.
*
* @param backend where to get the variables from
* @param regexp regular expression to match against config names (can be NULL)
* @param callback the function to call on each variable
* @param payload the data to pass to the callback
* @return 0 or an error code.
*/
git_config_backend_foreach_match :: (backend: *git_config_backend, regexp: *u8, callback: git_config_foreach_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Lock the backend with the highest priority
*
* Locking disallows anybody else from writing to that backend. Any
* updates made after locking will not be visible to a reader until
* the file is unlocked.
*
* You can apply the changes by calling `git_transaction_commit()`
* before freeing the transaction. Either of these actions will unlock
* the config.
*
* @param tx the resulting transaction, use this to commit or undo the
* changes
* @param cfg the configuration in which to lock
* @return 0 or an error code
*/
git_config_lock :: (tx: **git_transaction, cfg: *git_config) -> s32 #foreign libgit2;

/**
* Reference lookup strategy
*
* These behave like the --tags and --all options to git-describe,
* namely they say to look for any reference in either refs/tags/ or
* refs/ respectively.
*/
git_describe_strategy_t :: enum s32 {
    DEFAULT :: 0;
    TAGS    :: 1;
    ALL     :: 2;
}

/**
* Describe options structure
*
* Initialize with `GIT_DESCRIBE_OPTIONS_INIT`. Alternatively, you can
* use `git_describe_options_init`.
*
*/
git_describe_options :: struct {
    version:                     u32;

    max_candidates_tags:         u32; /**< default: 10 */
    describe_strategy:           u32; /**< default: GIT_DESCRIBE_DEFAULT */
    pattern:                     *u8;

    /**
    * When calculating the distance from the matching tag or
    * reference, only walk down the first-parent ancestry.
    */
    only_follow_first_parent:    s32;

    /**
    * If no matching tag or reference is found, the describe
    * operation would normally fail. If this option is set, it
    * will instead fall back to showing the full id of the
    * commit.
    */
    show_commit_oid_as_fallback: s32;
}

/**
* Initialize git_describe_options structure
*
* Initializes a `git_describe_options` with default values. Equivalent to creating
* an instance with GIT_DESCRIBE_OPTIONS_INIT.
*
* @param opts The `git_describe_options` struct to initialize.
* @param version The struct version; pass `GIT_DESCRIBE_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_describe_options_init :: (opts: *git_describe_options, version: u32) -> s32 #foreign libgit2;

/**
* Describe format options structure
*
* Initialize with `GIT_DESCRIBE_FORMAT_OPTIONS_INIT`. Alternatively, you can
* use `git_describe_format_options_init`.
*
*/
git_describe_format_options :: struct {
    version:                u32;

    /**
    * Size of the abbreviated commit id to use. This value is the
    * lower bound for the length of the abbreviated string. The
    * default is 7.
    */
    abbreviated_size:       u32;

    /**
    * Set to use the long format even when a shorter name could be used.
    */
    always_use_long_format: s32;

    /**
    * If the workdir is dirty and this is set, this string will
    * be appended to the description string.
    */
    dirty_suffix:           *u8;
}

/**
* Initialize git_describe_format_options structure
*
* Initializes a `git_describe_format_options` with default values. Equivalent to creating
* an instance with GIT_DESCRIBE_FORMAT_OPTIONS_INIT.
*
* @param opts The `git_describe_format_options` struct to initialize.
* @param version The struct version; pass `GIT_DESCRIBE_FORMAT_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_describe_format_options_init :: (opts: *git_describe_format_options, version: u32) -> s32 #foreign libgit2;

git_describe_result :: struct {}

/**
* Describe a commit
*
* Perform the describe operation on the given committish object.
*
* @param result pointer to store the result. You must free this once
* you're done with it.
* @param committish a committish to describe
* @param opts the lookup options (or NULL for defaults)
* @return 0 or an error code.
*/
git_describe_commit :: (result: **git_describe_result, committish: *git_object, opts: *git_describe_options) -> s32 #foreign libgit2;

/**
* Describe a commit
*
* Perform the describe operation on the current commit and the
* worktree. After performing describe on HEAD, a status is run and the
* description is considered to be dirty if there are.
*
* @param out pointer to store the result. You must free this once
* you're done with it.
* @param repo the repository in which to perform the describe
* @param opts the lookup options (or NULL for defaults)
* @return 0 or an error code.
*/
git_describe_workdir :: (out: **git_describe_result, repo: *git_repository, opts: *git_describe_options) -> s32 #foreign libgit2;

/**
* Print the describe result to a buffer
*
* @param out The buffer to store the result
* @param result the result from `git_describe_commit()` or
* `git_describe_workdir()`.
* @param opts the formatting options (or NULL for defaults)
* @return 0 or an error code.
*/
git_describe_format :: (out: *git_buf, result: *git_describe_result, opts: *git_describe_format_options) -> s32 #foreign libgit2;

/**
* Free the describe result.
*
* @param result The result to free.
*/
git_describe_result_free :: (result: *git_describe_result) -> void #foreign libgit2;

/** Generic return codes */
git_error_code :: enum s32 {
    OK              :: 0;

    ERROR           :: -1;

    ENOTFOUND       :: -3;
    EEXISTS         :: -4;
    EAMBIGUOUS      :: -5;
    EBUFS           :: -6;

    EUSER           :: -7;

    EBAREREPO       :: -8;
    EUNBORNBRANCH   :: -9;
    EUNMERGED       :: -10;
    ENONFASTFORWARD :: -11;
    EINVALIDSPEC    :: -12;
    ECONFLICT       :: -13;
    ELOCKED         :: -14;
    EMODIFIED       :: -15;
    EAUTH           :: -16;
    ECERTIFICATE    :: -17;
    EAPPLIED        :: -18;
    EPEEL           :: -19;
    EEOF            :: -20;
    EINVALID        :: -21;
    EUNCOMMITTED    :: -22;
    EDIRECTORY      :: -23;
    EMERGECONFLICT  :: -24;

    PASSTHROUGH     :: -30;
    ITEROVER        :: -31;
    RETRY           :: -32;
    EMISMATCH       :: -33;
    EINDEXDIRTY     :: -34;
    EAPPLYFAIL      :: -35;
    EOWNER          :: -36;
    TIMEOUT         :: -37;
    EUNCHANGED      :: -38;
    ENOTSUPPORTED   :: -39;
    EREADONLY       :: -40;
}

/**
* Error classes are the category of error. They reflect the area of the
* code where an error occurred.
*/
git_error_t :: enum s32 {
    NONE       :: 0;
    NOMEMORY   :: 1;
    OS         :: 2;
    INVALID    :: 3;
    REFERENCE  :: 4;
    ZLIB       :: 5;
    REPOSITORY :: 6;
    CONFIG     :: 7;
    REGEX      :: 8;
    ODB        :: 9;
    INDEX      :: 10;
    OBJECT     :: 11;
    NET        :: 12;
    TAG        :: 13;
    TREE       :: 14;
    INDEXER    :: 15;
    SSL        :: 16;
    SUBMODULE  :: 17;
    THREAD     :: 18;
    STASH      :: 19;
    CHECKOUT   :: 20;
    FETCHHEAD  :: 21;
    MERGE      :: 22;
    SSH        :: 23;
    FILTER     :: 24;
    REVERT     :: 25;
    CALLBACK   :: 26;
    CHERRYPICK :: 27;
    DESCRIBE   :: 28;
    REBASE     :: 29;
    FILESYSTEM :: 30;
    PATCH      :: 31;
    WORKTREE   :: 32;
    SHA        :: 33;
    HTTP       :: 34;
    INTERNAL   :: 35;
    GRAFTS     :: 36;
}

/**
* Structure to store extra details of the last error that occurred.
*
* This is kept on a per-thread basis if GIT_THREADS was defined when the
* library was build, otherwise one is kept globally for the library
*/
git_error :: struct {
    message: *u8; /**< The error message for the last error. */
    klass:   s32; /**< The category of the last error. @type git_error_t */
}

/**
* Return the last `git_error` object that was generated for the
* current thread.
*
* This function will never return NULL.
*
* Callers should not rely on this to determine whether an error has
* occurred. For error checking, callers should examine the return
* codes of libgit2 functions.
*
* This call can only reliably report error messages when an error
* has occurred. (It may contain stale information if it is called
* after a different function that succeeds.)
*
* The memory for this object is managed by libgit2. It should not
* be freed.
*
* @return A pointer to a `git_error` object that describes the error.
*/
git_error_last :: () -> *git_error #foreign libgit2;

/**
* Filters are applied in one of two directions: smudging - which is
* exporting a file from the Git object database to the working directory,
* and cleaning - which is importing a file from the working directory to
* the Git object database.  These values control which direction of
* change is being applied.
*/
git_filter_mode_t :: enum s32 {
    TO_WORKTREE :: 0;
    SMUDGE      :: 0;
    TO_ODB      :: 1;
    CLEAN       :: 1;
}

/**
* Filter option flags.
*/
git_filter_flag_t :: enum s32 {
    DEFAULT                :: 0;

    ALLOW_UNSAFE           :: 1;

    NO_SYSTEM_ATTRIBUTES   :: 2;

    ATTRIBUTES_FROM_HEAD   :: 4;

    ATTRIBUTES_FROM_COMMIT :: 8;
}

/**
* Filtering options
*/
git_filter_options :: struct {
    version:        u32;

    /** See `git_filter_flag_t` above */
    flags:          u32;

    commit_id:      *git_oid;

    /**
    * The commit to load attributes from, when
    * `GIT_FILTER_ATTRIBUTES_FROM_COMMIT` is specified.
    */
    attr_commit_id: git_oid;
}

git_filter :: struct {}

git_filter_list :: struct {}

/**
* Load the filter list for a given path.
*
* This will return 0 (success) but set the output git_filter_list to NULL
* if no filters are requested for the given file.
*
* @param filters Output newly created git_filter_list (or NULL)
* @param repo Repository object that contains `path`
* @param blob The blob to which the filter will be applied (if known)
* @param path Relative path of the file to be filtered
* @param mode Filtering direction (WT->ODB or ODB->WT)
* @param flags Combination of `git_filter_flag_t` flags
* @return 0 on success (which could still return NULL if no filters are
*         needed for the requested file), <0 on error
*/
git_filter_list_load :: (filters: **git_filter_list, repo: *git_repository, blob: *git_blob, path: *u8, mode: git_filter_mode_t, flags: u32) -> s32 #foreign libgit2;

/**
* Load the filter list for a given path.
*
* This will return 0 (success) but set the output git_filter_list to NULL
* if no filters are requested for the given file.
*
* @param filters Output newly created git_filter_list (or NULL)
* @param repo Repository object that contains `path`
* @param blob The blob to which the filter will be applied (if known)
* @param path Relative path of the file to be filtered
* @param mode Filtering direction (WT->ODB or ODB->WT)
* @param opts The `git_filter_options` to use when loading filters
* @return 0 on success (which could still return NULL if no filters are
*         needed for the requested file), <0 on error
*/
git_filter_list_load_ext :: (filters: **git_filter_list, repo: *git_repository, blob: *git_blob, path: *u8, mode: git_filter_mode_t, opts: *git_filter_options) -> s32 #foreign libgit2;

/**
* Query the filter list to see if a given filter (by name) will run.
* The built-in filters "crlf" and "ident" can be queried, otherwise this
* is the name of the filter specified by the filter attribute.
*
* This will return 0 if the given filter is not in the list, or 1 if
* the filter will be applied.
*
* @param filters A loaded git_filter_list (or NULL)
* @param name The name of the filter to query
* @return 1 if the filter is in the list, 0 otherwise
*/
git_filter_list_contains :: (filters: *git_filter_list, name: *u8) -> s32 #foreign libgit2;

/**
* Apply filter list to a data buffer.
*
* @param out Buffer to store the result of the filtering
* @param filters A loaded git_filter_list (or NULL)
* @param in Buffer containing the data to filter
* @param in_len The length of the input buffer
* @return 0 on success, an error code otherwise
*/
git_filter_list_apply_to_buffer :: (out: *git_buf, filters: *git_filter_list, in: *u8, in_len: u64) -> s32 #foreign libgit2;

/**
* Apply a filter list to the contents of a file on disk
*
* @param out buffer into which to store the filtered file
* @param filters the list of filters to apply
* @param repo the repository in which to perform the filtering
* @param path the path of the file to filter, a relative path will be
* taken as relative to the workdir
* @return 0 or an error code.
*/
git_filter_list_apply_to_file :: (out: *git_buf, filters: *git_filter_list, repo: *git_repository, path: *u8) -> s32 #foreign libgit2;

/**
* Apply a filter list to the contents of a blob
*
* @param out buffer into which to store the filtered file
* @param filters the list of filters to apply
* @param blob the blob to filter
* @return 0 or an error code.
*/
git_filter_list_apply_to_blob :: (out: *git_buf, filters: *git_filter_list, blob: *git_blob) -> s32 #foreign libgit2;

/**
* Apply a filter list to an arbitrary buffer as a stream
*
* @param filters the list of filters to apply
* @param buffer the buffer to filter
* @param len the size of the buffer
* @param target the stream into which the data will be written
* @return 0 or an error code.
*/
git_filter_list_stream_buffer :: (filters: *git_filter_list, buffer: *u8, len: u64, target: *git_writestream) -> s32 #foreign libgit2;

/**
* Apply a filter list to a file as a stream
*
* @param filters the list of filters to apply
* @param repo the repository in which to perform the filtering
* @param path the path of the file to filter, a relative path will be
* taken as relative to the workdir
* @param target the stream into which the data will be written
* @return 0 or an error code.
*/
git_filter_list_stream_file :: (filters: *git_filter_list, repo: *git_repository, path: *u8, target: *git_writestream) -> s32 #foreign libgit2;

/**
* Apply a filter list to a blob as a stream
*
* @param filters the list of filters to apply
* @param blob the blob to filter
* @param target the stream into which the data will be written
* @return 0 or an error code.
*/
git_filter_list_stream_blob :: (filters: *git_filter_list, blob: *git_blob, target: *git_writestream) -> s32 #foreign libgit2;

/**
* Free a git_filter_list
*
* @param filters A git_filter_list created by `git_filter_list_load`
*/
git_filter_list_free :: (filters: *git_filter_list) -> void #foreign libgit2;

/**
* Rebase options
*
* Use to tell the rebase machinery how to operate.
*/
git_rebase_options :: struct {
    version:           u32;

    /**
    * Used by `git_rebase_init`, this will instruct other clients working
    * on this rebase that you want a quiet rebase experience, which they
    * may choose to provide in an application-specific manner.  This has no
    * effect upon libgit2 directly, but is provided for interoperability
    * between Git tools.
    */
    quiet:             s32;

    /**
    * Used by `git_rebase_init`, this will begin an in-memory rebase,
    * which will allow callers to step through the rebase operations and
    * commit the rebased changes, but will not rewind HEAD or update the
    * repository to be in a rebasing state.  This will not interfere with
    * the working directory (if there is one).
    */
    inmemory:          s32;

    /**
    * Used by `git_rebase_finish`, this is the name of the notes reference
    * used to rewrite notes for rebased commits when finishing the rebase;
    * if NULL, the contents of the configuration option `notes.rewriteRef`
    * is examined, unless the configuration option `notes.rewrite.rebase`
    * is set to false.  If `notes.rewriteRef` is also NULL, notes will
    * not be rewritten.
    */
    rewrite_notes_ref: *u8;

    /**
    * Options to control how trees are merged during `git_rebase_next`.
    */
    merge_options:     git_merge_options;

    /**
    * Options to control how files are written during `git_rebase_init`,
    * `git_rebase_next` and `git_rebase_abort`.  Note that during
    * `abort`, these options will add an implied `GIT_CHECKOUT_FORCE`
    * to match git semantics.
    */
    checkout_options:  git_checkout_options;

    /**
    * Optional callback that allows users to override commit
    * creation in `git_rebase_commit`.  If specified, users can
    * create their own commit and provide the commit ID, which
    * may be useful for signing commits or otherwise customizing
    * the commit creation.
    *
    * If this callback returns `GIT_PASSTHROUGH`, then
    * `git_rebase_commit` will continue to create the commit.
    */
    commit_create_cb:  git_commit_create_cb;

    /**
    * If provided, this will be called with the commit content, allowing
    * a signature to be added to the rebase commit. Can be skipped with
    * GIT_PASSTHROUGH. If GIT_PASSTHROUGH is returned, a commit will be made
    * without a signature.
    *
    * This field is only used when performing git_rebase_commit.
    *
    * This callback is not invoked if a `git_commit_create_cb` is
    * specified.
    *
    * This callback is deprecated; users should provide a
    * creation callback as `commit_create_cb` that produces a
    * commit buffer, signs it, and commits it.
    */
    signing_cb:        #type (unknown0: *git_buf, unknown1: *git_buf, unknown2: *u8, unknown3: *void) -> s32 #c_call;

    /**
    * This will be passed to each of the callbacks in this struct
    * as the last parameter.
    */
    payload:           *void;
}

/**
* Type of rebase operation in-progress after calling `git_rebase_next`.
*/
git_rebase_operation_t :: enum s32 {
    PICK   :: 0;

    REWORD :: 1;

    EDIT   :: 2;

    SQUASH :: 3;

    FIXUP  :: 4;

    EXEC   :: 5;
}

/**
* A rebase operation
*
* Describes a single instruction/operation to be performed during the
* rebase.
*/
git_rebase_operation :: struct {
    /** The type of rebase operation. */
    type: git_rebase_operation_t;

    /**
    * The commit ID being cherry-picked.  This will be populated for
    * all operations except those of type `GIT_REBASE_OPERATION_EXEC`.
    */
    id:   git_oid;

    /**
    * The executable the user has requested be run.  This will only
    * be populated for operations of type `GIT_REBASE_OPERATION_EXEC`.
    */
    exec: *u8;
}

/**
* Initialize git_rebase_options structure
*
* Initializes a `git_rebase_options` with default values. Equivalent to
* creating an instance with `GIT_REBASE_OPTIONS_INIT`.
*
* @param opts The `git_rebase_options` struct to initialize.
* @param version The struct version; pass `GIT_REBASE_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_rebase_options_init :: (opts: *git_rebase_options, version: u32) -> s32 #foreign libgit2;

/**
* Initializes a rebase operation to rebase the changes in `branch`
* relative to `upstream` onto another branch.  To begin the rebase
* process, call `git_rebase_next`.  When you have finished with this
* object, call `git_rebase_free`.
*
* @param out Pointer to store the rebase object
* @param repo The repository to perform the rebase
* @param branch The terminal commit to rebase, or NULL to rebase the
*               current branch
* @param upstream The commit to begin rebasing from, or NULL to rebase all
*                 reachable commits
* @param onto The branch to rebase onto, or NULL to rebase onto the given
*             upstream
* @param opts Options to specify how rebase is performed, or NULL
* @return Zero on success; -1 on failure.
*/
git_rebase_init :: (out: **git_rebase, repo: *git_repository, branch: *git_annotated_commit, upstream: *git_annotated_commit, onto: *git_annotated_commit, opts: *git_rebase_options) -> s32 #foreign libgit2;

/**
* Opens an existing rebase that was previously started by either an
* invocation of `git_rebase_init` or by another client.
*
* @param out Pointer to store the rebase object
* @param repo The repository that has a rebase in-progress
* @param opts Options to specify how rebase is performed
* @return Zero on success; -1 on failure.
*/
git_rebase_open :: (out: **git_rebase, repo: *git_repository, opts: *git_rebase_options) -> s32 #foreign libgit2;

/**
* Gets the original `HEAD` ref name for merge rebases.
*
* @param rebase The in-progress rebase.
* @return The original `HEAD` ref name
*/
git_rebase_orig_head_name :: (rebase: *git_rebase) -> *u8 #foreign libgit2;

/**
* Gets the original `HEAD` id for merge rebases.
*
* @param rebase The in-progress rebase.
* @return The original `HEAD` id
*/
git_rebase_orig_head_id :: (rebase: *git_rebase) -> *git_oid #foreign libgit2;

/**
* Gets the `onto` ref name for merge rebases.
*
* @param rebase The in-progress rebase.
* @return The `onto` ref name
*/
git_rebase_onto_name :: (rebase: *git_rebase) -> *u8 #foreign libgit2;

/**
* Gets the `onto` id for merge rebases.
*
* @param rebase The in-progress rebase.
* @return The `onto` id
*/
git_rebase_onto_id :: (rebase: *git_rebase) -> *git_oid #foreign libgit2;

/**
* Gets the count of rebase operations that are to be applied.
*
* @param rebase The in-progress rebase
* @return The number of rebase operations in total
*/
git_rebase_operation_entrycount :: (rebase: *git_rebase) -> u64 #foreign libgit2;

/**
* Gets the index of the rebase operation that is currently being applied.
* If the first operation has not yet been applied (because you have
* called `init` but not yet `next`) then this returns
* `GIT_REBASE_NO_OPERATION`.
*
* @param rebase The in-progress rebase
* @return The index of the rebase operation currently being applied.
*/
git_rebase_operation_current :: (rebase: *git_rebase) -> u64 #foreign libgit2;

/**
* Gets the rebase operation specified by the given index.
*
* @param rebase The in-progress rebase
* @param idx The index of the rebase operation to retrieve
* @return The rebase operation or NULL if `idx` was out of bounds
*/
git_rebase_operation_byindex :: (rebase: *git_rebase, idx: u64) -> *git_rebase_operation #foreign libgit2;

/**
* Performs the next rebase operation and returns the information about it.
* If the operation is one that applies a patch (which is any operation except
* GIT_REBASE_OPERATION_EXEC) then the patch will be applied and the index and
* working directory will be updated with the changes.  If there are conflicts,
* you will need to address those before committing the changes.
*
* @param operation Pointer to store the rebase operation that is to be performed next
* @param rebase The rebase in progress
* @return Zero on success; -1 on failure.
*/
git_rebase_next :: (operation: **git_rebase_operation, rebase: *git_rebase) -> s32 #foreign libgit2;

/**
* Gets the index produced by the last operation, which is the result
* of `git_rebase_next` and which will be committed by the next
* invocation of `git_rebase_commit`.  This is useful for resolving
* conflicts in an in-memory rebase before committing them.  You must
* call `git_index_free` when you are finished with this.
*
* This is only applicable for in-memory rebases; for rebases within
* a working directory, the changes were applied to the repository's
* index.
*
* @param index The result index of the last operation.
* @param rebase The in-progress rebase.
* @return 0 or an error code
*/
git_rebase_inmemory_index :: (index: **git_index, rebase: *git_rebase) -> s32 #foreign libgit2;

/**
* Commits the current patch.  You must have resolved any conflicts that
* were introduced during the patch application from the `git_rebase_next`
* invocation.
*
* @param id Pointer in which to store the OID of the newly created commit
* @param rebase The rebase that is in-progress
* @param author The author of the updated commit, or NULL to keep the
*        author from the original commit
* @param committer The committer of the rebase
* @param message_encoding The encoding for the message in the commit,
*        represented with a standard encoding name.  If message is NULL,
*        this should also be NULL, and the encoding from the original
*        commit will be maintained.  If message is specified, this may be
*        NULL to indicate that "UTF-8" is to be used.
* @param message The message for this commit, or NULL to use the message
*        from the original commit.
* @return Zero on success, GIT_EUNMERGED if there are unmerged changes in
*        the index, GIT_EAPPLIED if the current commit has already
*        been applied to the upstream and there is nothing to commit,
*        -1 on failure.
*/
git_rebase_commit :: (id: *git_oid, rebase: *git_rebase, author: *git_signature, committer: *git_signature, message_encoding: *u8, message: *u8) -> s32 #foreign libgit2;

/**
* Aborts a rebase that is currently in progress, resetting the repository
* and working directory to their state before rebase began.
*
* @param rebase The rebase that is in-progress
* @return Zero on success; GIT_ENOTFOUND if a rebase is not in progress,
*         -1 on other errors.
*/
git_rebase_abort :: (rebase: *git_rebase) -> s32 #foreign libgit2;

/**
* Finishes a rebase that is currently in progress once all patches have
* been applied.
*
* @param rebase The rebase that is in-progress
* @param signature The identity that is finishing the rebase (optional)
* @return Zero on success; -1 on error
*/
git_rebase_finish :: (rebase: *git_rebase, signature: *git_signature) -> s32 #foreign libgit2;

/**
* Frees the `git_rebase` object.
*
* @param rebase The rebase object
*/
git_rebase_free :: (rebase: *git_rebase) -> void #foreign libgit2;

/**
* Available tracing levels.  When tracing is set to a particular level,
* callers will be provided tracing at the given level and all lower levels.
*/
git_trace_level_t :: enum s32 {
    NONE  :: 0;

    FATAL :: 1;

    ERROR :: 2;

    WARN  :: 3;

    INFO  :: 4;

    DEBUG :: 5;

    TRACE :: 6;
}

/**
* An instance for a tracing function
*
* @param level the trace level
* @param msg the trace message
*/
git_trace_cb :: #type (level: git_trace_level_t, msg: *u8) -> void #c_call;

/**
* Sets the system tracing configuration to the specified level with the
* specified callback.  When system events occur at a level equal to, or
* lower than, the given level they will be reported to the given callback.
*
* @param level Level to set tracing to
* @param cb Function to call with trace data
* @return 0 or an error code
*/
git_trace_set :: (level: git_trace_level_t, cb: git_trace_cb) -> s32 #foreign libgit2;

/**
* Options for revert
*/
git_revert_options :: struct {
    version:       u32;

    /** For merge commits, the "mainline" is treated as the parent. */
    mainline:      u32;

    merge_opts:    git_merge_options; /**< Options for the merging */
    checkout_opts: git_checkout_options; /**< Options for the checkout */
}

/**
* Initialize git_revert_options structure
*
* Initializes a `git_revert_options` with default values. Equivalent to
* creating an instance with `GIT_REVERT_OPTIONS_INIT`.
*
* @param opts The `git_revert_options` struct to initialize.
* @param version The struct version; pass `GIT_REVERT_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_revert_options_init :: (opts: *git_revert_options, version: u32) -> s32 #foreign libgit2;

/**
* Reverts the given commit against the given "our" commit, producing an
* index that reflects the result of the revert.
*
* The returned index must be freed explicitly with `git_index_free`.
*
* @param out pointer to store the index result in
* @param repo the repository that contains the given commits
* @param revert_commit the commit to revert
* @param our_commit the commit to revert against (eg, HEAD)
* @param mainline the parent of the revert commit, if it is a merge
* @param merge_options the merge options (or null for defaults)
* @return zero on success, -1 on failure.
*/
git_revert_commit :: (out: **git_index, repo: *git_repository, revert_commit: *git_commit, our_commit: *git_commit, mainline: u32, merge_options: *git_merge_options) -> s32 #foreign libgit2;

/**
* Reverts the given commit, producing changes in the index and working directory.
*
* @param repo the repository to revert
* @param commit the commit to revert
* @param given_opts the revert options (or null for defaults)
* @return zero on success, -1 on failure.
*/
git_revert :: (repo: *git_repository, commit: *git_commit, given_opts: *git_revert_options) -> s32 #foreign libgit2;

/**
* Find a single object, as specified by a revision string.
*
* See `man gitrevisions`, or
* http://git-scm.com/docs/git-rev-parse.html#_specifying_revisions for
* information on the syntax accepted.
*
* The returned object should be released with `git_object_free` when no
* longer needed.
*
* @param out pointer to output object
* @param repo the repository to search in
* @param spec the textual specification for an object
* @return 0 on success, GIT_ENOTFOUND, GIT_EAMBIGUOUS, GIT_EINVALIDSPEC or an error code
*/
git_revparse_single :: (out: **git_object, repo: *git_repository, spec: *u8) -> s32 #foreign libgit2;

/**
* Find a single object and intermediate reference by a revision string.
*
* See `man gitrevisions`, or
* http://git-scm.com/docs/git-rev-parse.html#_specifying_revisions for
* information on the syntax accepted.
*
* In some cases (`@{<-n>}` or `<branchname>@{upstream}`), the expression may
* point to an intermediate reference. When such expressions are being passed
* in, `reference_out` will be valued as well.
*
* The returned object should be released with `git_object_free` and the
* returned reference with `git_reference_free` when no longer needed.
*
* @param object_out pointer to output object
* @param reference_out pointer to output reference or NULL
* @param repo the repository to search in
* @param spec the textual specification for an object
* @return 0 on success, GIT_ENOTFOUND, GIT_EAMBIGUOUS, GIT_EINVALIDSPEC
* or an error code
*/
git_revparse_ext :: (object_out: **git_object, reference_out: **git_reference, repo: *git_repository, spec: *u8) -> s32 #foreign libgit2;

/**
* Revparse flags.  These indicate the intended behavior of the spec passed to
* git_revparse.
*/
git_revspec_t :: enum s32 {
    SINGLE     :: 1;

    RANGE      :: 2;

    MERGE_BASE :: 4;
}

/**
* Git Revision Spec: output of a `git_revparse` operation
*/
git_revspec :: struct {
    /** The left element of the revspec; must be freed by the user */
    from:  *git_object;

    /** The right element of the revspec; must be freed by the user */
    to:    *git_object;

    /** The intent of the revspec (i.e. `git_revspec_mode_t` flags) */
    flags: u32;
}

/**
* Parse a revision string for `from`, `to`, and intent.
*
* See `man gitrevisions` or
* http://git-scm.com/docs/git-rev-parse.html#_specifying_revisions for
* information on the syntax accepted.
*
* @param revspec Pointer to an user-allocated git_revspec struct where
*	              the result of the rev-parse will be stored
* @param repo the repository to search in
* @param spec the rev-parse spec to parse
* @return 0 on success, GIT_INVALIDSPEC, GIT_ENOTFOUND, GIT_EAMBIGUOUS or an error code
*/
git_revparse :: (revspec: *git_revspec, repo: *git_repository, spec: *u8) -> s32 #foreign libgit2;

/**
* Stash flags
*/
git_stash_flags :: enum s32 {
    DEFAULT           :: 0;

    KEEP_INDEX        :: 1;

    INCLUDE_UNTRACKED :: 2;

    INCLUDE_IGNORED   :: 4;

    KEEP_ALL          :: 8;
}

/**
* Save the local modifications to a new stash.
*
* @param out Object id of the commit containing the stashed state.
* This commit is also the target of the direct reference refs/stash.
* @param repo The owning repository.
* @param stasher The identity of the person performing the stashing.
* @param message Optional description along with the stashed state.
* @param flags Flags to control the stashing process. (see GIT_STASH_* above)
* @return 0 on success, GIT_ENOTFOUND where there's nothing to stash,
* or error code.
*/
git_stash_save :: (out: *git_oid, repo: *git_repository, stasher: *git_signature, message: *u8, flags: u32) -> s32 #foreign libgit2;

/**
* Stash save options structure
*
* Initialize with `GIT_STASH_SAVE_OPTIONS_INIT`. Alternatively, you can
* use `git_stash_save_options_init`.
*
*/
git_stash_save_options :: struct {
    version: u32;

    /** Flags to control the stashing process. (see GIT_STASH_* above) */
    flags:   u32;

    /** The identity of the person performing the stashing. */
    stasher: *git_signature;

    /** Optional description along with the stashed state. */
    message: *u8;

    /** Optional paths that control which files are stashed. */
    paths:   git_strarray;
}

/**
* Initialize git_stash_save_options structure
*
* Initializes a `git_stash_save_options` with default values. Equivalent to
* creating an instance with `GIT_STASH_SAVE_OPTIONS_INIT`.
*
* @param opts The `git_stash_save_options` struct to initialize.
* @param version The struct version; pass `GIT_STASH_SAVE_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_stash_save_options_init :: (opts: *git_stash_save_options, version: u32) -> s32 #foreign libgit2;

/**
* Save the local modifications to a new stash, with options.
*
* @param out Object id of the commit containing the stashed state.
* This commit is also the target of the direct reference refs/stash.
* @param repo The owning repository.
* @param opts The stash options.
* @return 0 on success, GIT_ENOTFOUND where there's nothing to stash,
* or error code.
*/
git_stash_save_with_opts :: (out: *git_oid, repo: *git_repository, opts: *git_stash_save_options) -> s32 #foreign libgit2;

/** Stash application flags. */
git_stash_apply_flags :: enum s32 {
    DEFAULT         :: 0;

    REINSTATE_INDEX :: 1;
}

/** Stash apply progression states */
git_stash_apply_progress_t :: enum s32 {
    NONE               :: 0;

    LOADING_STASH      :: 1;

    ANALYZE_INDEX      :: 2;

    ANALYZE_MODIFIED   :: 3;

    ANALYZE_UNTRACKED  :: 4;

    CHECKOUT_UNTRACKED :: 5;

    CHECKOUT_MODIFIED  :: 6;

    DONE               :: 7;
}

/**
* Stash application progress notification function.
* Return 0 to continue processing, or a negative value to
* abort the stash application.
*
* @param progress the progress information
* @param payload the user-specified payload to the apply function
* @return 0 on success, -1 on error
*/
git_stash_apply_progress_cb :: #type (progress: git_stash_apply_progress_t, payload: *void) -> s32 #c_call;

/**
* Stash application options structure
*
* Initialize with `GIT_STASH_APPLY_OPTIONS_INIT`. Alternatively, you can
* use `git_stash_apply_options_init`.
*
*/
git_stash_apply_options :: struct {
    version:          u32;

    /** See `git_stash_apply_flags`, above. */
    flags:            u32;

    /** Options to use when writing files to the working directory. */
    checkout_options: git_checkout_options;

    /** Optional callback to notify the consumer of application progress. */
    progress_cb:      git_stash_apply_progress_cb;
    progress_payload: *void;
}

/**
* Initialize git_stash_apply_options structure
*
* Initializes a `git_stash_apply_options` with default values. Equivalent to
* creating an instance with `GIT_STASH_APPLY_OPTIONS_INIT`.
*
* @param opts The `git_stash_apply_options` struct to initialize.
* @param version The struct version; pass `GIT_STASH_APPLY_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_stash_apply_options_init :: (opts: *git_stash_apply_options, version: u32) -> s32 #foreign libgit2;

/**
* Apply a single stashed state from the stash list.
*
* If local changes in the working directory conflict with changes in the
* stash then GIT_EMERGECONFLICT will be returned.  In this case, the index
* will always remain unmodified and all files in the working directory will
* remain unmodified.  However, if you are restoring untracked files or
* ignored files and there is a conflict when applying the modified files,
* then those files will remain in the working directory.
*
* If passing the GIT_STASH_APPLY_REINSTATE_INDEX flag and there would be
* conflicts when reinstating the index, the function will return
* GIT_EMERGECONFLICT and both the working directory and index will be left
* unmodified.
*
* @param repo The owning repository.
* @param index The position within the stash list. 0 points to the
*              most recent stashed state.
* @param options Optional options to control how stashes are applied.
*
* @return 0 on success, GIT_ENOTFOUND if there's no stashed state for the
*         given index, GIT_EMERGECONFLICT if changes exist in the working
*         directory, or an error code
*/
git_stash_apply :: (repo: *git_repository, index: u64, options: *git_stash_apply_options) -> s32 #foreign libgit2;

/**
* This is a callback function you can provide to iterate over all the
* stashed states that will be invoked per entry.
*
* @param index The position within the stash list. 0 points to the
*              most recent stashed state.
* @param message The stash message.
* @param stash_id The commit oid of the stashed state.
* @param payload Extra parameter to callback function.
* @return 0 to continue iterating or non-zero to stop.
*/
git_stash_cb :: #type (index: u64, message: *u8, stash_id: *git_oid, payload: *void) -> s32 #c_call;

/**
* Loop over all the stashed states and issue a callback for each one.
*
* If the callback returns a non-zero value, this will stop looping.
*
* @param repo Repository where to find the stash.
*
* @param callback Callback to invoke per found stashed state. The most
*                 recent stash state will be enumerated first.
*
* @param payload Extra parameter to callback function.
*
* @return 0 on success, non-zero callback return value, or error code.
*/
git_stash_foreach :: (repo: *git_repository, callback: git_stash_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Remove a single stashed state from the stash list.
*
* @param repo The owning repository.
*
* @param index The position within the stash list. 0 points to the
* most recent stashed state.
*
* @return 0 on success, GIT_ENOTFOUND if there's no stashed state for the given
* index, or error code.
*/
git_stash_drop :: (repo: *git_repository, index: u64) -> s32 #foreign libgit2;

/**
* Apply a single stashed state from the stash list and remove it from the list
* if successful.
*
* @param repo The owning repository.
* @param index The position within the stash list. 0 points to the
*              most recent stashed state.
* @param options Optional options to control how stashes are applied.
*
* @return 0 on success, GIT_ENOTFOUND if there's no stashed state for the given
* index, or error code. (see git_stash_apply() above for details)
*/
git_stash_pop :: (repo: *git_repository, index: u64, options: *git_stash_apply_options) -> s32 #foreign libgit2;

/**
* Status flags for a single file.
*
* A combination of these values will be returned to indicate the status of
* a file.  Status compares the working directory, the index, and the
* current HEAD of the repository.  The `GIT_STATUS_INDEX` set of flags
* represents the status of file in the index relative to the HEAD, and the
* `GIT_STATUS_WT` set of flags represent the status of the file in the
* working directory relative to the index.
*/
git_status_t :: enum s32 {
    CURRENT          :: 0;

    INDEX_NEW        :: 1;
    INDEX_MODIFIED   :: 2;
    INDEX_DELETED    :: 4;
    INDEX_RENAMED    :: 8;
    INDEX_TYPECHANGE :: 16;

    WT_NEW           :: 128;
    WT_MODIFIED      :: 256;
    WT_DELETED       :: 512;
    WT_TYPECHANGE    :: 1024;
    WT_RENAMED       :: 2048;
    WT_UNREADABLE    :: 4096;

    IGNORED          :: 16384;
    CONFLICTED       :: 32768;
}

/**
* Function pointer to receive status on individual files
*
* @param path is the path to the file
* @param status_flags the `git_status_t` values for file's status
* @param payload the user-specified payload to the foreach function
* @return 0 on success, or a negative number on failure
*/
git_status_cb :: #type (path: *u8, status_flags: u32, payload: *void) -> s32 #c_call;

/**
* Select the files on which to report status.
*
* With `git_status_foreach_ext`, this will control which changes get
* callbacks.  With `git_status_list_new`, these will control which
* changes are included in the list.
*/
git_status_show_t :: enum s32 {
    INDEX_AND_WORKDIR :: 0;

    INDEX_ONLY        :: 1;

    WORKDIR_ONLY      :: 2;
}

/**
* Flags to control status callbacks
*
* Calling `git_status_foreach()` is like calling the extended version
* with: GIT_STATUS_OPT_INCLUDE_IGNORED, GIT_STATUS_OPT_INCLUDE_UNTRACKED,
* and GIT_STATUS_OPT_RECURSE_UNTRACKED_DIRS.  Those options are bundled
* together as `GIT_STATUS_OPT_DEFAULTS` if you want them as a baseline.
*/
git_status_opt_t :: enum s32 {
    INCLUDE_UNTRACKED               :: 1;

    INCLUDE_IGNORED                 :: 2;

    INCLUDE_UNMODIFIED              :: 4;

    EXCLUDE_SUBMODULES              :: 8;

    RECURSE_UNTRACKED_DIRS          :: 16;

    DISABLE_PATHSPEC_MATCH          :: 32;

    RECURSE_IGNORED_DIRS            :: 64;

    RENAMES_HEAD_TO_INDEX           :: 128;

    RENAMES_INDEX_TO_WORKDIR        :: 256;

    SORT_CASE_SENSITIVELY           :: 512;

    SORT_CASE_INSENSITIVELY         :: 1024;

    RENAMES_FROM_REWRITES           :: 2048;

    NO_REFRESH                      :: 4096;

    UPDATE_INDEX                    :: 8192;

    INCLUDE_UNREADABLE              :: 16384;

    INCLUDE_UNREADABLE_AS_UNTRACKED :: 32768;
}

/**
* Options to control how `git_status_foreach_ext()` will issue callbacks.
*
* Initialize with `GIT_STATUS_OPTIONS_INIT`. Alternatively, you can
* use `git_status_options_init`.
*
*/
git_status_options :: struct {
    /**
    * The struct version; pass `GIT_STATUS_OPTIONS_VERSION`.
    */
    version:          u32;

    /**
    * The `show` value is one of the `git_status_show_t` constants that
    * control which files to scan and in what order. The default is
    * `GIT_STATUS_SHOW_INDEX_AND_WORKDIR`.
    */
    show:             git_status_show_t;

    /**
    * The `flags` value is an OR'ed combination of the
    * `git_status_opt_t` values above. The default is
    * `GIT_STATUS_OPT_DEFAULTS`, which matches git's default
    * behavior.
    */
    flags:            u32;

    /**
    * The `pathspec` is an array of path patterns to match (using
    * fnmatch-style matching), or just an array of paths to match
    * exactly if `GIT_STATUS_OPT_DISABLE_PATHSPEC_MATCH` is specified
    * in the flags.
    */
    pathspec:         git_strarray;

    /**
    * The `baseline` is the tree to be used for comparison to the
    * working directory and index; defaults to HEAD.
    */
    baseline:         *git_tree;

    /**
    * Threshold above which similar files will be considered renames.
    * This is equivalent to the -M option. Defaults to 50.
    */
    rename_threshold: u16;
}

/**
* Initialize git_status_options structure
*
* Initializes a `git_status_options` with default values. Equivalent to
* creating an instance with `GIT_STATUS_OPTIONS_INIT`.
*
* @param opts The `git_status_options` struct to initialize.
* @param version The struct version; pass `GIT_STATUS_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_status_options_init :: (opts: *git_status_options, version: u32) -> s32 #foreign libgit2;

/**
* A status entry, providing the differences between the file as it exists
* in HEAD and the index, and providing the differences between the index
* and the working directory.
*
* The `status` value provides the status flags for this file.
*
* The `head_to_index` value provides detailed information about the
* differences between the file in HEAD and the file in the index.
*
* The `index_to_workdir` value provides detailed information about the
* differences between the file in the index and the file in the
* working directory.
*/
git_status_entry :: struct {
    status:           git_status_t;
    head_to_index:    *git_diff_delta;
    index_to_workdir: *git_diff_delta;
}

/**
* Gather file statuses and run a callback for each one.
*
* The callback is passed the path of the file, the status (a combination of
* the `git_status_t` values above) and the `payload` data pointer passed
* into this function.
*
* If the callback returns a non-zero value, this function will stop looping
* and return that value to caller.
*
* @param repo A repository object
* @param callback The function to call on each file
* @param payload Pointer to pass through to callback function
* @return 0 on success, non-zero callback return value, or error code
*/
git_status_foreach :: (repo: *git_repository, callback: git_status_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Gather file status information and run callbacks as requested.
*
* This is an extended version of the `git_status_foreach()` API that
* allows for more granular control over which paths will be processed and
* in what order.  See the `git_status_options` structure for details
* about the additional controls that this makes available.
*
* Note that if a `pathspec` is given in the `git_status_options` to filter
* the status, then the results from rename detection (if you enable it) may
* not be accurate.  To do rename detection properly, this must be called
* with no `pathspec` so that all files can be considered.
*
* @param repo Repository object
* @param opts Status options structure
* @param callback The function to call on each file
* @param payload Pointer to pass through to callback function
* @return 0 on success, non-zero callback return value, or error code
*/
git_status_foreach_ext :: (repo: *git_repository, opts: *git_status_options, callback: git_status_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Get file status for a single file.
*
* This tries to get status for the filename that you give.  If no files
* match that name (in either the HEAD, index, or working directory), this
* returns GIT_ENOTFOUND.
*
* If the name matches multiple files (for example, if the `path` names a
* directory or if running on a case- insensitive filesystem and yet the
* HEAD has two entries that both match the path), then this returns
* GIT_EAMBIGUOUS because it cannot give correct results.
*
* This does not do any sort of rename detection.  Renames require a set of
* targets and because of the path filtering, there is not enough
* information to check renames correctly.  To check file status with rename
* detection, there is no choice but to do a full `git_status_list_new` and
* scan through looking for the path that you are interested in.
*
* @param status_flags Output combination of git_status_t values for file
* @param repo A repository object
* @param path The exact path to retrieve status for relative to the
* repository working directory
* @return 0 on success, GIT_ENOTFOUND if the file is not found in the HEAD,
*      index, and work tree, GIT_EAMBIGUOUS if `path` matches multiple files
*      or if it refers to a folder, and -1 on other errors.
*/
git_status_file :: (status_flags: *u32, repo: *git_repository, path: *u8) -> s32 #foreign libgit2;

/**
* Gather file status information and populate the `git_status_list`.
*
* Note that if a `pathspec` is given in the `git_status_options` to filter
* the status, then the results from rename detection (if you enable it) may
* not be accurate.  To do rename detection properly, this must be called
* with no `pathspec` so that all files can be considered.
*
* @param out Pointer to store the status results in
* @param repo Repository object
* @param opts Status options structure
* @return 0 on success or error code
*/
git_status_list_new :: (out: **git_status_list, repo: *git_repository, opts: *git_status_options) -> s32 #foreign libgit2;

/**
* Gets the count of status entries in this list.
*
* If there are no changes in status (at least according the options given
* when the status list was created), this can return 0.
*
* @param statuslist Existing status list object
* @return the number of status entries
*/
git_status_list_entrycount :: (statuslist: *git_status_list) -> u64 #foreign libgit2;

/**
* Get a pointer to one of the entries in the status list.
*
* The entry is not modifiable and should not be freed.
*
* @param statuslist Existing status list object
* @param idx Position of the entry
* @return Pointer to the entry; NULL if out of bounds
*/
git_status_byindex :: (statuslist: *git_status_list, idx: u64) -> *git_status_entry #foreign libgit2;

/**
* Free an existing status list
*
* @param statuslist Existing status list object
*/
git_status_list_free :: (statuslist: *git_status_list) -> void #foreign libgit2;

/**
* Test if the ignore rules apply to a given file.
*
* This function checks the ignore rules to see if they would apply to the
* given file.  This indicates if the file would be ignored regardless of
* whether the file is already in the index or committed to the repository.
*
* One way to think of this is if you were to do "git add ." on the
* directory containing the file, would it be added or not?
*
* @param ignored Boolean returning 0 if the file is not ignored, 1 if it is
* @param repo A repository object
* @param path The file to check ignores for, rooted at the repo's workdir.
* @return 0 if ignore rules could be processed for the file (regardless
*         of whether it exists or not), or an error < 0 if they could not.
*/
git_status_should_ignore :: (ignored: *s32, repo: *git_repository, path: *u8) -> s32 #foreign libgit2;

/**
* Return codes for submodule status.
*
* A combination of these flags will be returned to describe the status of a
* submodule.  Depending on the "ignore" property of the submodule, some of
* the flags may never be returned because they indicate changes that are
* supposed to be ignored.
*
* Submodule info is contained in 4 places: the HEAD tree, the index, config
* files (both .git/config and .gitmodules), and the working directory.  Any
* or all of those places might be missing information about the submodule
* depending on what state the repo is in.  We consider all four places to
* build the combination of status flags.
*
* There are four values that are not really status, but give basic info
* about what sources of submodule data are available.  These will be
* returned even if ignore is set to "ALL".
*
* * IN_HEAD   - superproject head contains submodule
* * IN_INDEX  - superproject index contains submodule
* * IN_CONFIG - superproject gitmodules has submodule
* * IN_WD     - superproject workdir has submodule
*
* The following values will be returned so long as ignore is not "ALL".
*
* * INDEX_ADDED       - in index, not in head
* * INDEX_DELETED     - in head, not in index
* * INDEX_MODIFIED    - index and head don't match
* * WD_UNINITIALIZED  - workdir contains empty directory
* * WD_ADDED          - in workdir, not index
* * WD_DELETED        - in index, not workdir
* * WD_MODIFIED       - index and workdir head don't match
*
* The following can only be returned if ignore is "NONE" or "UNTRACKED".
*
* * WD_INDEX_MODIFIED - submodule workdir index is dirty
* * WD_WD_MODIFIED    - submodule workdir has modified files
*
* Lastly, the following will only be returned for ignore "NONE".
*
* * WD_UNTRACKED      - wd contains untracked files
*/
git_submodule_status_t :: enum s32 {
    IN_HEAD           :: 1;
    IN_INDEX          :: 2;
    IN_CONFIG         :: 4;
    IN_WD             :: 8;
    INDEX_ADDED       :: 16;
    INDEX_DELETED     :: 32;
    INDEX_MODIFIED    :: 64;
    WD_UNINITIALIZED  :: 128;
    WD_ADDED          :: 256;
    WD_DELETED        :: 512;
    WD_MODIFIED       :: 1024;
    WD_INDEX_MODIFIED :: 2048;
    WD_WD_MODIFIED    :: 4096;
    WD_UNTRACKED      :: 8192;
}

/**
* Function pointer to receive each submodule
*
* @param sm git_submodule currently being visited
* @param name name of the submodule
* @param payload value you passed to the foreach function as payload
* @return 0 on success or error code
*/
git_submodule_cb :: #type (sm: *git_submodule, name: *u8, payload: *void) -> s32 #c_call;

/**
* Submodule update options structure
*
* Initialize with `GIT_SUBMODULE_UPDATE_OPTIONS_INIT`. Alternatively, you can
* use `git_submodule_update_options_init`.
*
*/
git_submodule_update_options :: struct {
    version:       u32;

    /**
    * These options are passed to the checkout step. To disable
    * checkout, set the `checkout_strategy` to `GIT_CHECKOUT_NONE`
    * or `GIT_CHECKOUT_DRY_RUN`.
    */
    checkout_opts: git_checkout_options;

    /**
    * Options which control the fetch, including callbacks.
    *
    * The callbacks to use for reporting fetch progress, and for acquiring
    * credentials in the event they are needed.
    */
    fetch_opts:    git_fetch_options;

    /**
    * Allow fetching from the submodule's default remote if the target
    * commit isn't found. Enabled by default.
    */
    allow_fetch:   s32;
}

/**
* Initialize git_submodule_update_options structure
*
* Initializes a `git_submodule_update_options` with default values. Equivalent to
* creating an instance with `GIT_SUBMODULE_UPDATE_OPTIONS_INIT`.
*
* @param opts The `git_submodule_update_options` struct to initialize.
* @param version The struct version; pass `GIT_SUBMODULE_UPDATE_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_submodule_update_options_init :: (opts: *git_submodule_update_options, version: u32) -> s32 #foreign libgit2;

/**
* Update a submodule. This will clone a missing submodule and
* checkout the subrepository to the commit specified in the index of
* the containing repository. If the submodule repository doesn't contain
* the target commit (e.g. because fetchRecurseSubmodules isn't set), then
* the submodule is fetched using the fetch options supplied in options.
*
* @param submodule Submodule object
* @param init If the submodule is not initialized, setting this flag to true
*        will initialize the submodule before updating. Otherwise, this will
*        return an error if attempting to update an uninitialized repository.
*        but setting this to true forces them to be updated.
* @param options configuration options for the update.  If NULL, the
*        function works as though GIT_SUBMODULE_UPDATE_OPTIONS_INIT was passed.
* @return 0 on success, any non-zero return value from a callback
*         function, or a negative value to indicate an error (use
*         `git_error_last` for a detailed error message).
*/
git_submodule_update :: (submodule: *git_submodule, init: s32, options: *git_submodule_update_options) -> s32 #foreign libgit2;

/**
* Lookup submodule information by name or path.
*
* Given either the submodule name or path (they are usually the same), this
* returns a structure describing the submodule.
*
* There are two expected error scenarios:
*
* - The submodule is not mentioned in the HEAD, the index, and the config,
*   but does "exist" in the working directory (i.e. there is a subdirectory
*   that appears to be a Git repository).  In this case, this function
*   returns GIT_EEXISTS to indicate a sub-repository exists but not in a
*   state where a git_submodule can be instantiated.
* - The submodule is not mentioned in the HEAD, index, or config and the
*   working directory doesn't contain a value git repo at that path.
*   There may or may not be anything else at that path, but nothing that
*   looks like a submodule.  In this case, this returns GIT_ENOTFOUND.
*
* You must call `git_submodule_free` when done with the submodule.
*
* @param out Output ptr to submodule; pass NULL to just get return code
* @param repo The parent repository
* @param name The name of or path to the submodule; trailing slashes okay
* @return 0 on success, GIT_ENOTFOUND if submodule does not exist,
*         GIT_EEXISTS if a repository is found in working directory only,
*         -1 on other errors.
*/
git_submodule_lookup :: (out: **git_submodule, repo: *git_repository, name: *u8) -> s32 #foreign libgit2;

/**
* Create an in-memory copy of a submodule. The copy must be explicitly
* free'd or it will leak.
*
* @param out Pointer to store the copy of the submodule.
* @param source Original submodule to copy.
* @return 0
*/
git_submodule_dup :: (out: **git_submodule, source: *git_submodule) -> s32 #foreign libgit2;

/**
* Release a submodule
*
* @param submodule Submodule object
*/
git_submodule_free :: (submodule: *git_submodule) -> void #foreign libgit2;

/**
* Iterate over all tracked submodules of a repository.
*
* See the note on `git_submodule` above.  This iterates over the tracked
* submodules as described therein.
*
* If you are concerned about items in the working directory that look like
* submodules but are not tracked, the diff API will generate a diff record
* for workdir items that look like submodules but are not tracked, showing
* them as added in the workdir.  Also, the status API will treat the entire
* subdirectory of a contained git repo as a single GIT_STATUS_WT_NEW item.
*
* @param repo The repository
* @param callback Function to be called with the name of each submodule.
*        Return a non-zero value to terminate the iteration.
* @param payload Extra data to pass to callback
* @return 0 on success, -1 on error, or non-zero return value of callback
*/
git_submodule_foreach :: (repo: *git_repository, callback: git_submodule_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Set up a new git submodule for checkout.
*
* This does "git submodule add" up to the fetch and checkout of the
* submodule contents.  It preps a new submodule, creates an entry in
* .gitmodules and creates an empty initialized repository either at the
* given path in the working directory or in .git/modules with a gitlink
* from the working directory to the new repo.
*
* To fully emulate "git submodule add" call this function, then open the
* submodule repo and perform the clone step as needed (if you don't need
* anything custom see `git_submodule_add_clone()`). Lastly, call
* `git_submodule_add_finalize()` to wrap up adding the new submodule and
* .gitmodules to the index to be ready to commit.
*
* You must call `git_submodule_free` on the submodule object when done.
*
* @param out The newly created submodule ready to open for clone
* @param repo The repository in which you want to create the submodule
* @param url URL for the submodule's remote
* @param path Path at which the submodule should be created
* @param use_gitlink Should workdir contain a gitlink to the repo in
*        .git/modules vs. repo directly in workdir.
* @return 0 on success, GIT_EEXISTS if submodule already exists,
*         -1 on other errors.
*/
git_submodule_add_setup :: (out: **git_submodule, repo: *git_repository, url: *u8, path: *u8, use_gitlink: s32) -> s32 #foreign libgit2;

/**
* Perform the clone step for a newly created submodule.
*
* This performs the necessary `git_clone` to setup a newly-created submodule.
*
* @param out The newly created repository object. Optional.
* @param submodule The submodule currently waiting for its clone.
* @param opts The options to use.
*
* @return 0 on success, -1 on other errors (see git_clone).
*/
git_submodule_clone :: (out: **git_repository, submodule: *git_submodule, opts: *git_submodule_update_options) -> s32 #foreign libgit2;

/**
* Resolve the setup of a new git submodule.
*
* This should be called on a submodule once you have called add setup
* and done the clone of the submodule.  This adds the .gitmodules file
* and the newly cloned submodule to the index to be ready to be committed
* (but doesn't actually do the commit).
*
* @param submodule The submodule to finish adding.
* @return 0 or an error code.
*/
git_submodule_add_finalize :: (submodule: *git_submodule) -> s32 #foreign libgit2;

/**
* Add current submodule HEAD commit to index of superproject.
*
* @param submodule The submodule to add to the index
* @param write_index Boolean if this should immediately write the index
*            file.  If you pass this as false, you will have to get the
*            git_index and explicitly call `git_index_write()` on it to
*            save the change.
* @return 0 on success, <0 on failure
*/
git_submodule_add_to_index :: (submodule: *git_submodule, write_index: s32) -> s32 #foreign libgit2;

/**
* Get the containing repository for a submodule.
*
* This returns a pointer to the repository that contains the submodule.
* This is a just a reference to the repository that was passed to the
* original `git_submodule_lookup()` call, so if that repository has been
* freed, then this may be a dangling reference.
*
* @param submodule Pointer to submodule object
* @return Pointer to `git_repository`
*/
git_submodule_owner :: (submodule: *git_submodule) -> *git_repository #foreign libgit2;

/**
* Get the name of submodule.
*
* @param submodule Pointer to submodule object
* @return Pointer to the submodule name
*/
git_submodule_name :: (submodule: *git_submodule) -> *u8 #foreign libgit2;

/**
* Get the path to the submodule.
*
* The path is almost always the same as the submodule name, but the
* two are actually not required to match.
*
* @param submodule Pointer to submodule object
* @return Pointer to the submodule path
*/
git_submodule_path :: (submodule: *git_submodule) -> *u8 #foreign libgit2;

/**
* Get the URL for the submodule.
*
* @param submodule Pointer to submodule object
* @return Pointer to the submodule url
*/
git_submodule_url :: (submodule: *git_submodule) -> *u8 #foreign libgit2;

/**
* Resolve a submodule url relative to the given repository.
*
* @param out buffer to store the absolute submodule url in
* @param repo Pointer to repository object
* @param url Relative url
* @return 0 or an error code
*/
git_submodule_resolve_url :: (out: *git_buf, repo: *git_repository, url: *u8) -> s32 #foreign libgit2;

/**
* Get the branch for the submodule.
*
* @param submodule Pointer to submodule object
* @return Pointer to the submodule branch
*/
git_submodule_branch :: (submodule: *git_submodule) -> *u8 #foreign libgit2;

/**
* Set the branch for the submodule in the configuration
*
* After calling this, you may wish to call `git_submodule_sync()` to
* write the changes to the checked out submodule repository.
*
* @param repo the repository to affect
* @param name the name of the submodule to configure
* @param branch Branch that should be used for the submodule
* @return 0 on success, <0 on failure
*/
git_submodule_set_branch :: (repo: *git_repository, name: *u8, branch: *u8) -> s32 #foreign libgit2;

/**
* Set the URL for the submodule in the configuration
*
*
* After calling this, you may wish to call `git_submodule_sync()` to
* write the changes to the checked out submodule repository.
*
* @param repo the repository to affect
* @param name the name of the submodule to configure
* @param url URL that should be used for the submodule
* @return 0 on success, <0 on failure
*/
git_submodule_set_url :: (repo: *git_repository, name: *u8, url: *u8) -> s32 #foreign libgit2;

/**
* Get the OID for the submodule in the index.
*
* @param submodule Pointer to submodule object
* @return Pointer to git_oid or NULL if submodule is not in index.
*/
git_submodule_index_id :: (submodule: *git_submodule) -> *git_oid #foreign libgit2;

/**
* Get the OID for the submodule in the current HEAD tree.
*
* @param submodule Pointer to submodule object
* @return Pointer to git_oid or NULL if submodule is not in the HEAD.
*/
git_submodule_head_id :: (submodule: *git_submodule) -> *git_oid #foreign libgit2;

/**
* Get the OID for the submodule in the current working directory.
*
* This returns the OID that corresponds to looking up 'HEAD' in the checked
* out submodule.  If there are pending changes in the index or anything
* else, this won't notice that.  You should call `git_submodule_status()`
* for a more complete picture about the state of the working directory.
*
* @param submodule Pointer to submodule object
* @return Pointer to git_oid or NULL if submodule is not checked out.
*/
git_submodule_wd_id :: (submodule: *git_submodule) -> *git_oid #foreign libgit2;

/**
* Get the ignore rule that will be used for the submodule.
*
* These values control the behavior of `git_submodule_status()` for this
* submodule.  There are four ignore values:
*
*  - **GIT_SUBMODULE_IGNORE_NONE** will consider any change to the contents
*    of the submodule from a clean checkout to be dirty, including the
*    addition of untracked files.  This is the default if unspecified.
*  - **GIT_SUBMODULE_IGNORE_UNTRACKED** examines the contents of the
*    working tree (i.e. call `git_status_foreach()` on the submodule) but
*    UNTRACKED files will not count as making the submodule dirty.
*  - **GIT_SUBMODULE_IGNORE_DIRTY** means to only check if the HEAD of the
*    submodule has moved for status.  This is fast since it does not need to
*    scan the working tree of the submodule at all.
*  - **GIT_SUBMODULE_IGNORE_ALL** means not to open the submodule repo.
*    The working directory will be consider clean so long as there is a
*    checked out version present.
*
* @param submodule The submodule to check
* @return The current git_submodule_ignore_t valyue what will be used for
*         this submodule.
*/
git_submodule_ignore :: (submodule: *git_submodule) -> git_submodule_ignore_t #foreign libgit2;

/**
* Set the ignore rule for the submodule in the configuration
*
* This does not affect any currently-loaded instances.
*
* @param repo the repository to affect
* @param name the name of the submdule
* @param ignore The new value for the ignore rule
* @return 0 or an error code
*/
git_submodule_set_ignore :: (repo: *git_repository, name: *u8, ignore: git_submodule_ignore_t) -> s32 #foreign libgit2;

/**
* Get the update rule that will be used for the submodule.
*
* This value controls the behavior of the `git submodule update` command.
* There are four useful values documented with `git_submodule_update_t`.
*
* @param submodule The submodule to check
* @return The current git_submodule_update_t value that will be used
*         for this submodule.
*/
git_submodule_update_strategy :: (submodule: *git_submodule) -> git_submodule_update_t #foreign libgit2;

/**
* Set the update rule for the submodule in the configuration
*
* This setting won't affect any existing instances.
*
* @param repo the repository to affect
* @param name the name of the submodule to configure
* @param update The new value to use
* @return 0 or an error code
*/
git_submodule_set_update :: (repo: *git_repository, name: *u8, update: git_submodule_update_t) -> s32 #foreign libgit2;

/**
* Read the fetchRecurseSubmodules rule for a submodule.
*
* This accesses the submodule.<name>.fetchRecurseSubmodules value for
* the submodule that controls fetching behavior for the submodule.
*
* Note that at this time, libgit2 does not honor this setting and the
* fetch functionality current ignores submodules.
*
* @param submodule the submodule to examine
* @return the submodule recursion configuration
*/
git_submodule_fetch_recurse_submodules :: (submodule: *git_submodule) -> git_submodule_recurse_t #foreign libgit2;

/**
* Set the fetchRecurseSubmodules rule for a submodule in the configuration
*
* This setting won't affect any existing instances.
*
* @param repo the repository to affect
* @param name the submodule to configure
* @param fetch_recurse_submodules the submodule recursion configuration
* @return old value for fetchRecurseSubmodules
*/
git_submodule_set_fetch_recurse_submodules :: (repo: *git_repository, name: *u8, fetch_recurse_submodules: git_submodule_recurse_t) -> s32 #foreign libgit2;

/**
* Copy submodule info into ".git/config" file.
*
* Just like "git submodule init", this copies information about the
* submodule into ".git/config".  You can use the accessor functions
* above to alter the in-memory git_submodule object and control what
* is written to the config, overriding what is in .gitmodules.
*
* @param submodule The submodule to write into the superproject config
* @param overwrite By default, existing entries will not be overwritten,
*                  but setting this to true forces them to be updated.
* @return 0 on success, <0 on failure.
*/
git_submodule_init :: (submodule: *git_submodule, overwrite: s32) -> s32 #foreign libgit2;

/**
* Set up the subrepository for a submodule in preparation for clone.
*
* This function can be called to init and set up a submodule
* repository from a submodule in preparation to clone it from
* its remote.
*
* @param out Output pointer to the created git repository.
* @param sm The submodule to create a new subrepository from.
* @param use_gitlink Should the workdir contain a gitlink to
*        the repo in .git/modules vs. repo directly in workdir.
* @return 0 on success, <0 on failure.
*/
git_submodule_repo_init :: (out: **git_repository, sm: *git_submodule, use_gitlink: s32) -> s32 #foreign libgit2;

/**
* Copy submodule remote info into submodule repo.
*
* This copies the information about the submodules URL into the checked out
* submodule config, acting like "git submodule sync".  This is useful if
* you have altered the URL for the submodule (or it has been altered by a
* fetch of upstream changes) and you need to update your local repo.
*
* @param submodule The submodule to copy.
* @return 0 or an error code.
*/
git_submodule_sync :: (submodule: *git_submodule) -> s32 #foreign libgit2;

/**
* Open the repository for a submodule.
*
* This is a newly opened repository object.  The caller is responsible for
* calling `git_repository_free()` on it when done.  Multiple calls to this
* function will return distinct `git_repository` objects.  This will only
* work if the submodule is checked out into the working directory.
*
* @param repo Pointer to the submodule repo which was opened
* @param submodule Submodule to be opened
* @return 0 on success, <0 if submodule repo could not be opened.
*/
git_submodule_open :: (repo: **git_repository, submodule: *git_submodule) -> s32 #foreign libgit2;

/**
* Reread submodule info from config, index, and HEAD.
*
* Call this to reread cached submodule information for this submodule if
* you have reason to believe that it has changed.
*
* @param submodule The submodule to reload
* @param force Force reload even if the data doesn't seem out of date
* @return 0 on success, <0 on error
*/
git_submodule_reload :: (submodule: *git_submodule, force: s32) -> s32 #foreign libgit2;

/**
* Get the status for a submodule.
*
* This looks at a submodule and tries to determine the status.  It
* will return a combination of the `GIT_SUBMODULE_STATUS` values above.
* How deeply it examines the working directory to do this will depend
* on the `git_submodule_ignore_t` value for the submodule.
*
* @param status Combination of `GIT_SUBMODULE_STATUS` flags
* @param repo the repository in which to look
* @param name name of the submodule
* @param ignore the ignore rules to follow
* @return 0 on success, <0 on error
*/
git_submodule_status :: (status: *u32, repo: *git_repository, name: *u8, ignore: git_submodule_ignore_t) -> s32 #foreign libgit2;

/**
* Get the locations of submodule information.
*
* This is a bit like a very lightweight version of `git_submodule_status`.
* It just returns a made of the first four submodule status values (i.e.
* the ones like GIT_SUBMODULE_STATUS_IN_HEAD, etc) that tell you where the
* submodule data comes from (i.e. the HEAD commit, gitmodules file, etc.).
* This can be useful if you want to know if the submodule is present in the
* working directory at this point in time, etc.
*
* @param location_status Combination of first four `GIT_SUBMODULE_STATUS` flags
* @param submodule Submodule for which to get status
* @return 0 on success, <0 on error
*/
git_submodule_location :: (location_status: *u32, submodule: *git_submodule) -> s32 #foreign libgit2;

/**
* List names of linked working trees
*
* The returned list should be released with `git_strarray_free`
* when no longer needed.
*
* @param out pointer to the array of working tree names
* @param repo the repo to use when listing working trees
* @return 0 or an error code
*/
git_worktree_list :: (out: *git_strarray, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Lookup a working tree by its name for a given repository
*
* @param out Output pointer to looked up worktree or `NULL`
* @param repo The repository containing worktrees
* @param name Name of the working tree to look up
* @return 0 or an error code
*/
git_worktree_lookup :: (out: **git_worktree, repo: *git_repository, name: *u8) -> s32 #foreign libgit2;

/**
* Open a worktree of a given repository
*
* If a repository is not the main tree but a worktree, this
* function will look up the worktree inside the parent
* repository and create a new `git_worktree` structure.
*
* @param out Out-pointer for the newly allocated worktree
* @param repo Repository to look up worktree for
* @return 0 or an error code
*/
git_worktree_open_from_repository :: (out: **git_worktree, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Free a previously allocated worktree
*
* @param wt worktree handle to close. If NULL nothing occurs.
*/
git_worktree_free :: (wt: *git_worktree) -> void #foreign libgit2;

/**
* Check if worktree is valid
*
* A valid worktree requires both the git data structures inside
* the linked parent repository and the linked working copy to be
* present.
*
* @param wt Worktree to check
* @return 0 when worktree is valid, error-code otherwise
*/
git_worktree_validate :: (wt: *git_worktree) -> s32 #foreign libgit2;

/**
* Worktree add options structure
*
* Initialize with `GIT_WORKTREE_ADD_OPTIONS_INIT`. Alternatively, you can
* use `git_worktree_add_options_init`.
*
*/
git_worktree_add_options :: struct {
    version:           u32;

    lock:              s32; /**< lock newly created worktree */
    checkout_existing: s32; /**< allow checkout of existing branch matching worktree name */
    ref:               *git_reference; /**< reference to use for the new worktree HEAD */

    /**
    * Options for the checkout.
    */
    checkout_options:  git_checkout_options;
}

/**
* Initialize git_worktree_add_options structure
*
* Initializes a `git_worktree_add_options` with default values. Equivalent to
* creating an instance with `GIT_WORKTREE_ADD_OPTIONS_INIT`.
*
* @param opts The `git_worktree_add_options` struct to initialize.
* @param version The struct version; pass `GIT_WORKTREE_ADD_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_worktree_add_options_init :: (opts: *git_worktree_add_options, version: u32) -> s32 #foreign libgit2;

/**
* Add a new working tree
*
* Add a new working tree for the repository, that is create the
* required data structures inside the repository and check out
* the current HEAD at `path`
*
* @param out Output pointer containing new working tree
* @param repo Repository to create working tree for
* @param name Name of the working tree
* @param path Path to create working tree at
* @param opts Options to modify default behavior. May be NULL
* @return 0 or an error code
*/
git_worktree_add :: (out: **git_worktree, repo: *git_repository, name: *u8, path: *u8, opts: *git_worktree_add_options) -> s32 #foreign libgit2;

/**
* Lock worktree if not already locked
*
* Lock a worktree, optionally specifying a reason why the linked
* working tree is being locked.
*
* @param wt Worktree to lock
* @param reason Reason why the working tree is being locked
* @return 0 on success, non-zero otherwise
*/
git_worktree_lock :: (wt: *git_worktree, reason: *u8) -> s32 #foreign libgit2;

/**
* Unlock a locked worktree
*
* @param wt Worktree to unlock
* @return 0 on success, 1 if worktree was not locked, error-code
*  otherwise
*/
git_worktree_unlock :: (wt: *git_worktree) -> s32 #foreign libgit2;

/**
* Check if worktree is locked
*
* A worktree may be locked if the linked working tree is stored
* on a portable device which is not available.
*
* @param reason Buffer to store reason in. If NULL no reason is stored.
* @param wt Worktree to check
* @return 0 when the working tree not locked, a value greater
*  than zero if it is locked, less than zero if there was an
*  error
*/
git_worktree_is_locked :: (reason: *git_buf, wt: *git_worktree) -> s32 #foreign libgit2;

/**
* Retrieve the name of the worktree
*
* @param wt Worktree to get the name for
* @return The worktree's name. The pointer returned is valid for the
*  lifetime of the git_worktree
*/
git_worktree_name :: (wt: *git_worktree) -> *u8 #foreign libgit2;

/**
* Retrieve the filesystem path for the worktree
*
* @param wt Worktree to get the path for
* @return The worktree's filesystem path. The pointer returned
*  is valid for the lifetime of the git_worktree.
*/
git_worktree_path :: (wt: *git_worktree) -> *u8 #foreign libgit2;

/**
* Flags which can be passed to git_worktree_prune to alter its
* behavior.
*/
git_worktree_prune_t :: enum s32 {
    VALID        :: 1;

    LOCKED       :: 2;

    WORKING_TREE :: 4;
}

/**
* Worktree prune options structure
*
* Initialize with `GIT_WORKTREE_PRUNE_OPTIONS_INIT`. Alternatively, you can
* use `git_worktree_prune_options_init`.
*
*/
git_worktree_prune_options :: struct {
    version: u32;

    /** A combination of `git_worktree_prune_t` */
    flags:   u32;
}

/**
* Initialize git_worktree_prune_options structure
*
* Initializes a `git_worktree_prune_options` with default values. Equivalent to
* creating an instance with `GIT_WORKTREE_PRUNE_OPTIONS_INIT`.
*
* @param opts The `git_worktree_prune_options` struct to initialize.
* @param version The struct version; pass `GIT_WORKTREE_PRUNE_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_worktree_prune_options_init :: (opts: *git_worktree_prune_options, version: u32) -> s32 #foreign libgit2;

/**
* Is the worktree prunable with the given options?
*
* A worktree is not prunable in the following scenarios:
*
* - the worktree is linking to a valid on-disk worktree. The
*   `valid` member will cause this check to be ignored.
* - the worktree is locked. The `locked` flag will cause this
*   check to be ignored.
*
* If the worktree is not valid and not locked or if the above
* flags have been passed in, this function will return a
* positive value. If the worktree is not prunable, an error
* message will be set (visible in `giterr_last`) with details about
* why.
*
* @param wt Worktree to check.
* @param opts The prunable options.
* @return 1 if the worktree is prunable, 0 otherwise, or an error code.
*/
git_worktree_is_prunable :: (wt: *git_worktree, opts: *git_worktree_prune_options) -> s32 #foreign libgit2;

/**
* Prune working tree
*
* Prune the working tree, that is remove the git data
* structures on disk. The repository will only be pruned of
* `git_worktree_is_prunable` succeeds.
*
* @param wt Worktree to prune
* @param opts Specifies which checks to override. See
*        `git_worktree_is_prunable`. May be NULL
* @return 0 or an error code
*/
git_worktree_prune :: (wt: *git_worktree, opts: *git_worktree_prune_options) -> s32 #foreign libgit2;

/**
* Payload for git_credential_userpass_plaintext.
*/
git_credential_userpass_payload :: struct {
    username: *u8;
    password: *u8;
}

/**
* Stock callback usable as a git_credential_acquire_cb.  This calls
* git_cred_userpass_plaintext_new unless the protocol has not specified
* `GIT_CREDENTIAL_USERPASS_PLAINTEXT` as an allowed type.
*
* @param out The newly created credential object.
* @param url The resource for which we are demanding a credential.
* @param user_from_url The username that was embedded in a "user\@host"
*                          remote url, or NULL if not included.
* @param allowed_types A bitmask stating which credential types are OK to return.
* @param payload The payload provided when specifying this callback.  (This is
*        interpreted as a `git_credential_userpass_payload*`.)
* @return 0 or an error code.
*/
git_credential_userpass :: (out: **git_credential, url: *u8, user_from_url: *u8, allowed_types: u32, payload: *void) -> s32 #foreign libgit2;

/**
* The base structure for all credential types
*/
git_credential :: struct {
    credtype: git_credential_t; /**< A type of credential */

    /** The deallocator for this type of credentials */
    free:     #type (cred: *git_credential) -> void #c_call;
}

/** A plaintext username and password */
git_credential_userpass_plaintext :: struct {
    parent:   git_credential; /**< The parent credential */
    username: *u8; /**< The username to authenticate as */
    password: *u8; /**< The password to use */
}

/** Username-only credential information */
git_credential_username :: struct {
    parent:   git_credential; /**< The parent credential */
    username: [1] u8; /**< The username to authenticate as */
}

/**
* A ssh key from disk
*/
git_credential_ssh_key :: struct {
    parent:     git_credential; /**< The parent credential */
    username:   *u8; /**< The username to authenticate as */
    publickey:  *u8; /**< The path to a public key */
    privatekey: *u8; /**< The path to a private key */
    passphrase: *u8; /**< Passphrase to decrypt the private key */
}

/**
* Keyboard-interactive based ssh authentication
*/
git_credential_ssh_interactive :: struct {
    parent:          git_credential; /**< The parent credential */
    username:        *u8; /**< The username to authenticate as */

    /**
    * Callback used for authentication.
    */
    prompt_callback: git_credential_ssh_interactive_cb;

    payload:         *void; /**< Payload passed to prompt_callback */
}

/**
* A key with a custom signature function
*/
git_credential_ssh_custom :: struct {
    parent:        git_credential; /**< The parent credential */
    username:      *u8; /**< The username to authenticate as */
    publickey:     *u8; /**< The public key data */
    publickey_len: u64; /**< Length of the public key */

    /**
    * Callback used to sign the data.
    */
    sign_callback: git_credential_sign_cb;

    payload:       *void; /**< Payload passed to prompt_callback */
}

/** @deprecated use git_attr_value_t */
git_attr_t :: git_attr_value_t;

git_blob_create_fromworkdir :: (id: *git_oid, repo: *git_repository, relative_path: *u8) -> s32 #foreign libgit2;
git_blob_create_fromdisk :: (id: *git_oid, repo: *git_repository, path: *u8) -> s32 #foreign libgit2;
git_blob_create_fromstream :: (out: **git_writestream, repo: *git_repository, hintpath: *u8) -> s32 #foreign libgit2;

git_blob_create_fromstream_commit :: (out: *git_oid, stream: *git_writestream) -> s32 #foreign libgit2;

git_blob_create_frombuffer :: (id: *git_oid, repo: *git_repository, buffer: *void, len: u64) -> s32 #foreign libgit2;

/** Deprecated in favor of `git_blob_filter`.
*
* @deprecated Use git_blob_filter
* @see git_blob_filter
*/
git_blob_filtered_content :: (out: *git_buf, blob: *git_blob, as_path: *u8, check_for_binary_data: s32) -> s32 #foreign libgit2;

/** Deprecated in favor of `git_filter_list_stream_buffer`.
*
* @deprecated Use git_filter_list_stream_buffer
* @see Use git_filter_list_stream_buffer
*/
git_filter_list_stream_data :: (filters: *git_filter_list, data: *git_buf, target: *git_writestream) -> s32 #foreign libgit2;

/** Deprecated in favor of `git_filter_list_apply_to_buffer`.
*
* @deprecated Use git_filter_list_apply_to_buffer
* @see Use git_filter_list_apply_to_buffer
*/
git_filter_list_apply_to_data :: (out: *git_buf, filters: *git_filter_list, in: *git_buf) -> s32 #foreign libgit2;

/**
* Write the contents of the tree builder as a tree object.
* This is an alias of `git_treebuilder_write` and is preserved
* for backward compatibility.
*
* This function is deprecated, but there is no plan to remove this
* function at this time.
*
* @deprecated Use git_treebuilder_write
* @see git_treebuilder_write
*/
git_treebuilder_write_with_buffer :: (oid: *git_oid, bld: *git_treebuilder, tree: *git_buf) -> s32 #foreign libgit2;

/**
* Resize the buffer allocation to make more space.
*
* This will attempt to grow the buffer to accommodate the target size.
*
* If the buffer refers to memory that was not allocated by libgit2 (i.e.
* the `asize` field is zero), then `ptr` will be replaced with a newly
* allocated block of data.  Be careful so that memory allocated by the
* caller is not lost.  As a special variant, if you pass `target_size` as
* 0 and the memory is not allocated by libgit2, this will allocate a new
* buffer of size `size` and copy the external data into it.
*
* Currently, this will never shrink a buffer, only expand it.
*
* If the allocation fails, this will return an error and the buffer will be
* marked as invalid for future operations, invaliding the contents.
*
* @param buffer The buffer to be resized; may or may not be allocated yet
* @param target_size The desired available size
* @return 0 on success, -1 on allocation failure
*/
git_buf_grow :: (buffer: *git_buf, target_size: u64) -> s32 #foreign libgit2;

/**
* Set buffer to a copy of some raw data.
*
* @param buffer The buffer to set
* @param data The data to copy into the buffer
* @param datalen The length of the data to copy into the buffer
* @return 0 on success, -1 on allocation failure
*/
git_buf_set :: (buffer: *git_buf, data: *void, datalen: u64) -> s32 #foreign libgit2;

/**
* Check quickly if buffer looks like it contains binary data
*
* @param buf Buffer to check
* @return 1 if buffer looks like non-text data
*/
git_buf_is_binary :: (buf: *git_buf) -> s32 #foreign libgit2;

/**
* Check quickly if buffer contains a NUL byte
*
* @param buf Buffer to check
* @return 1 if buffer contains a NUL byte
*/
git_buf_contains_nul :: (buf: *git_buf) -> s32 #foreign libgit2;

/**
* Free the memory referred to by the git_buf.  This is an alias of
* `git_buf_dispose` and is preserved for backward compatibility.
*
* This function is deprecated, but there is no plan to remove this
* function at this time.
*
* @deprecated Use git_buf_dispose
* @see git_buf_dispose
*/
git_buf_free :: (buffer: *git_buf) -> void #foreign libgit2;

/**
* Provide a commit signature during commit creation.
*
* Callers should instead define a `git_commit_create_cb` that
* generates a commit buffer using `git_commit_create_buffer`, sign
* that buffer and call `git_commit_create_with_signature`.
*
* @deprecated use a `git_commit_create_cb` instead
*/
git_commit_signing_cb :: #type (signature: *git_buf, signature_field: *git_buf, commit_content: *u8, payload: *void) -> s32 #c_call;

/** @deprecated use git_cvar_map */
git_cvar_map :: git_configmap;

/**
* Formatting options for diff e-mail generation
*/
git_diff_format_email_flags_t :: enum s32 {
    NONE                         :: 0;

    EXCLUDE_SUBJECT_PATCH_MARKER :: 1;
}

/**
* Options for controlling the formatting of the generated e-mail.
*
* @deprecated use `git_email_create_options`
*/
git_diff_format_email_options :: struct {
    version:       u32;

    /** see `git_diff_format_email_flags_t` above */
    flags:         u32;

    /** This patch number */
    patch_no:      u64;

    /** Total number of patches in this series */
    total_patches: u64;

    /** id to use for the commit */
    id:            *git_oid;

    /** Summary of the change */
    summary:       *u8;

    /** Commit message's body */
    body:          *u8;

    /** Author of the change */
    author:        *git_signature;
}

/**
* Create an e-mail ready patch from a diff.
*
* @deprecated git_email_create_from_diff
* @see git_email_create_from_diff
*/
git_diff_format_email :: (out: *git_buf, diff: *git_diff, opts: *git_diff_format_email_options) -> s32 #foreign libgit2;

/**
* Create an e-mail ready patch for a commit.
*
* @deprecated git_email_create_from_commit
* @see git_email_create_from_commit
*/
git_diff_commit_as_email :: (out: *git_buf, repo: *git_repository, commit: *git_commit, patch_no: u64, total_patches: u64, flags: u32, diff_opts: *git_diff_options) -> s32 #foreign libgit2;

/**
* Initialize git_diff_format_email_options structure
*
* Initializes a `git_diff_format_email_options` with default values. Equivalent
* to creating an instance with GIT_DIFF_FORMAT_EMAIL_OPTIONS_INIT.
*
* @param opts The `git_blame_options` struct to initialize.
* @param version The struct version; pass `GIT_DIFF_FORMAT_EMAIL_OPTIONS_VERSION`.
* @return Zero on success; -1 on failure.
*/
git_diff_format_email_options_init :: (opts: *git_diff_format_email_options, version: u32) -> s32 #foreign libgit2;

/**
* Return the last `git_error` object that was generated for the
* current thread.  This is an alias of `git_error_last` and is
* preserved for backward compatibility.
*
* This function is deprecated, but there is no plan to remove this
* function at this time.
*
* @deprecated Use git_error_last
* @see git_error_last
*/
giterr_last :: () -> *git_error #foreign libgit2;

/**
* Clear the last error.  This is an alias of `git_error_clear` and is
* preserved for backward compatibility.
*
* This function is deprecated, but there is no plan to remove this
* function at this time.
*
* @deprecated Use git_error_clear
* @see git_error_clear
*/
giterr_clear :: () -> void #foreign libgit2;

/**
* Sets the error message to the given string.  This is an alias of
* `git_error_set_str` and is preserved for backward compatibility.
*
* This function is deprecated, but there is no plan to remove this
* function at this time.
*
* @deprecated Use git_error_set_str
* @see git_error_set_str
*/
giterr_set_str :: (error_class: s32, _string: *u8) -> void #foreign libgit2;

/**
* Indicates that an out-of-memory situation occurred.  This is an alias
* of `git_error_set_oom` and is preserved for backward compatibility.
*
* This function is deprecated, but there is no plan to remove this
* function at this time.
*
* @deprecated Use git_error_set_oom
* @see git_error_set_oom
*/
giterr_set_oom :: () -> void #foreign libgit2;

git_index_add_frombuffer :: (index: *git_index, entry: *git_index_entry, buffer: *void, len: u64) -> s32 #foreign libgit2;

/**
* Get the size in bytes for the structure which
* acts as an in-memory representation of any given
* object type.
*
* For all the core types, this would the equivalent
* of calling `sizeof(git_commit)` if the core types
* were not opaque on the external API.
*
* @param type object type to get its size
* @return size in bytes of the object
*/
git_object__size :: (type: git_object_t) -> u64 #foreign libgit2;

/**
* Ensure the remote name is well-formed.
*
* @deprecated Use git_remote_name_is_valid
* @param remote_name name to be checked.
* @return 1 if the reference name is acceptable; 0 if it isn't
*/
git_remote_is_valid_name :: (remote_name: *u8) -> s32 #foreign libgit2;

/**
* Ensure the reference name is well-formed.
*
* Valid reference names must follow one of two patterns:
*
* 1. Top-level names must contain only capital letters and underscores,
*    and must begin and end with a letter. (e.g. "HEAD", "ORIG_HEAD").
* 2. Names prefixed with "refs/" can be almost anything.  You must avoid
*    the characters '~', '^', ':', '\\', '?', '[', and '*', and the
*    sequences ".." and "@{" which have special meaning to revparse.
*
* @deprecated Use git_reference_name_is_valid
* @param refname name to be checked.
* @return 1 if the reference name is acceptable; 0 if it isn't
*/
git_reference_is_valid_name :: (refname: *u8) -> s32 #foreign libgit2;

git_tag_create_frombuffer :: (oid: *git_oid, repo: *git_repository, buffer: *u8, force: s32) -> s32 #foreign libgit2;

/** @name Deprecated Revspec Constants
*
* These enumeration values are retained for backward compatibility.
* The newer versions of these values should be preferred in all new
* code.
*
* There is no plan to remove these backward compatibility values at
* this time.
*/
/**@{*/
git_revparse_mode_t :: git_revspec_t;

/** @name Deprecated Credential Types
*
* These types are retained for backward compatibility.  The newer
* versions of these values should be preferred in all new code.
*
* There is no plan to remove these backward compatibility values at
* this time.
*/
/**@{*/
git_cred :: git_credential;
git_cred_userpass_plaintext :: git_credential_userpass_plaintext;
git_cred_username :: git_credential_username;
git_cred_default :: git_credential_default;
git_cred_ssh_key :: git_credential_ssh_key;
git_cred_ssh_interactive :: git_credential_ssh_interactive;
git_cred_ssh_custom :: git_credential_ssh_custom;

git_cred_acquire_cb :: git_credential_acquire_cb;
git_cred_sign_callback :: git_credential_sign_cb;
git_cred_sign_cb :: git_credential_sign_cb;
git_cred_ssh_interactive_callback :: git_credential_ssh_interactive_cb;
git_cred_ssh_interactive_cb :: git_credential_ssh_interactive_cb;

git_cred_free :: (cred: *git_credential) -> void #foreign libgit2;
git_cred_has_username :: (cred: *git_credential) -> s32 #foreign libgit2;
git_cred_get_username :: (cred: *git_credential) -> *u8 #foreign libgit2;
git_cred_userpass_plaintext_new :: (out: **git_credential, username: *u8, password: *u8) -> s32 #foreign libgit2;

git_cred_default_new :: (out: **git_credential) -> s32 #foreign libgit2;
git_cred_username_new :: (out: **git_credential, username: *u8) -> s32 #foreign libgit2;
git_cred_ssh_key_new :: (out: **git_credential, username: *u8, publickey: *u8, privatekey: *u8, passphrase: *u8) -> s32 #foreign libgit2;

git_cred_ssh_key_memory_new :: (out: **git_credential, username: *u8, publickey: *u8, privatekey: *u8, passphrase: *u8) -> s32 #foreign libgit2;

git_cred_ssh_interactive_new :: (out: **git_credential, username: *u8, prompt_callback: git_credential_ssh_interactive_cb, payload: *void) -> s32 #foreign libgit2;

git_cred_ssh_key_from_agent :: (out: **git_credential, username: *u8) -> s32 #foreign libgit2;

git_cred_ssh_custom_new :: (out: **git_credential, username: *u8, publickey: *u8, publickey_len: u64, sign_callback: git_credential_sign_cb, payload: *void) -> s32 #foreign libgit2;

/* Deprecated Credential Helper Types */
git_cred_userpass_payload :: git_credential_userpass_payload;

git_cred_userpass :: (out: **git_credential, url: *u8, user_from_url: *u8, allowed_types: u32, payload: *void) -> s32 #foreign libgit2;

/** @name Deprecated Trace Callback Types
*
* These types are retained for backward compatibility.  The newer
* versions of these values should be preferred in all new code.
*
* There is no plan to remove these backward compatibility values at
* this time.
*/
/**@{*/
git_trace_callback :: git_trace_cb;

git_oid_iszero :: (id: *git_oid) -> s32 #foreign libgit2;

/**
* Free the memory referred to by the git_oidarray.  This is an alias of
* `git_oidarray_dispose` and is preserved for backward compatibility.
*
* This function is deprecated, but there is no plan to remove this
* function at this time.
*
* @deprecated Use git_oidarray_dispose
* @see git_oidarray_dispose
*/
git_oidarray_free :: (array: *git_oidarray) -> void #foreign libgit2;

/**
* This structure is used to provide callers information about the
* progress of indexing a packfile.
*
* This type is deprecated, but there is no plan to remove this
* type definition at this time.
*/
git_transfer_progress :: git_indexer_progress;

/**
* Type definition for progress callbacks during indexing.
*
* This type is deprecated, but there is no plan to remove this
* type definition at this time.
*/
git_transfer_progress_cb :: git_indexer_progress_cb;

/**
* Type definition for push transfer progress callbacks.
*
* This type is deprecated, but there is no plan to remove this
* type definition at this time.
*/
git_push_transfer_progress :: git_push_transfer_progress_cb;

/**
* Callback for listing the remote heads
*/
git_headlist_cb :: #type (rhead: *git_remote_head, payload: *void) -> s32 #c_call;

/**
* Copy a string array object from source to target.
*
* This function is deprecated, but there is no plan to remove this
* function at this time.
*
* @param tgt target
* @param src source
* @return 0 on success, < 0 on allocation failure
*/
git_strarray_copy :: (tgt: *git_strarray, src: *git_strarray) -> s32 #foreign libgit2;

/**
* Free the memory referred to by the git_strarray.  This is an alias of
* `git_strarray_dispose` and is preserved for backward compatibility.
*
* This function is deprecated, but there is no plan to remove this
* function at this time.
*
* @deprecated Use git_strarray_dispose
* @see git_strarray_dispose
*/
git_strarray_free :: (array: *git_strarray) -> void #foreign libgit2;

/** @name Deprecated Options Initialization Functions
*
* These functions are retained for backward compatibility.  The newer
* versions of these functions should be preferred in all new code.
*
* There is no plan to remove these backward compatibility functions at
* this time.
*/
/**@{*/
git_blame_init_options :: (opts: *git_blame_options, version: u32) -> s32 #foreign libgit2;
git_checkout_init_options :: (opts: *git_checkout_options, version: u32) -> s32 #foreign libgit2;
git_cherrypick_init_options :: (opts: *git_cherrypick_options, version: u32) -> s32 #foreign libgit2;
git_clone_init_options :: (opts: *git_clone_options, version: u32) -> s32 #foreign libgit2;
git_describe_init_options :: (opts: *git_describe_options, version: u32) -> s32 #foreign libgit2;
git_describe_init_format_options :: (opts: *git_describe_format_options, version: u32) -> s32 #foreign libgit2;
git_diff_init_options :: (opts: *git_diff_options, version: u32) -> s32 #foreign libgit2;
git_diff_find_init_options :: (opts: *git_diff_find_options, version: u32) -> s32 #foreign libgit2;
git_diff_format_email_init_options :: (opts: *git_diff_format_email_options, version: u32) -> s32 #foreign libgit2;

git_fetch_init_options :: (opts: *git_fetch_options, version: u32) -> s32 #foreign libgit2;
git_indexer_init_options :: (opts: *git_indexer_options, version: u32) -> s32 #foreign libgit2;
git_merge_init_options :: (opts: *git_merge_options, version: u32) -> s32 #foreign libgit2;
git_merge_file_init_input :: (input: *git_merge_file_input, version: u32) -> s32 #foreign libgit2;
git_merge_file_init_options :: (opts: *git_merge_file_options, version: u32) -> s32 #foreign libgit2;
git_proxy_init_options :: (opts: *git_proxy_options, version: u32) -> s32 #foreign libgit2;
git_push_init_options :: (opts: *git_push_options, version: u32) -> s32 #foreign libgit2;
git_rebase_init_options :: (opts: *git_rebase_options, version: u32) -> s32 #foreign libgit2;
git_remote_create_init_options :: (opts: *git_remote_create_options, version: u32) -> s32 #foreign libgit2;
git_repository_init_init_options :: (opts: *git_repository_init_options, version: u32) -> s32 #foreign libgit2;
git_revert_init_options :: (opts: *git_revert_options, version: u32) -> s32 #foreign libgit2;
git_stash_apply_init_options :: (opts: *git_stash_apply_options, version: u32) -> s32 #foreign libgit2;
git_status_init_options :: (opts: *git_status_options, version: u32) -> s32 #foreign libgit2;
git_submodule_update_init_options :: (opts: *git_submodule_update_options, version: u32) -> s32 #foreign libgit2;
git_worktree_add_init_options :: (opts: *git_worktree_add_options, version: u32) -> s32 #foreign libgit2;
git_worktree_prune_init_options :: (opts: *git_worktree_prune_options, version: u32) -> s32 #foreign libgit2;

/**
* Formatting options for diff e-mail generation
*/
git_email_create_flags_t :: enum s32 {
    DEFAULT       :: 0;

    OMIT_NUMBERS  :: 1;

    ALWAYS_NUMBER :: 2;

    NO_RENAMES    :: 4;
}

/**
* Options for controlling the formatting of the generated e-mail.
*/
git_email_create_options :: struct {
    version:        u32;

    /** see `git_email_create_flags_t` above */
    flags:          u32;

    /** Options to use when creating diffs */
    diff_opts:      git_diff_options;

    /** Options for finding similarities within diffs */
    diff_find_opts: git_diff_find_options;

    /**
    * The subject prefix, by default "PATCH".  If set to an empty
    * string ("") then only the patch numbers will be shown in the
    * prefix.  If the subject_prefix is empty and patch numbers
    * are not being shown, the prefix will be omitted entirely.
    */
    subject_prefix: *u8;

    /**
    * The starting patch number; this cannot be 0.  By default,
    * this is 1.
    */
    start_number:   u64;

    /** The "re-roll" number.  By default, there is no re-roll. */
    reroll_number:  u64;
}

/**
* Create a diff for a commit in mbox format for sending via email.
* The commit must not be a merge commit.
*
* @param out buffer to store the e-mail patch in
* @param commit commit to create a patch for
* @param opts email creation options
* @return 0 or an error code
*/
git_email_create_from_commit :: (out: *git_buf, commit: *git_commit, opts: *git_email_create_options) -> s32 #foreign libgit2;

/**
* Init the global state
*
* This function must be called before any other libgit2 function in
* order to set up global state and threading.
*
* This function may be called multiple times - it will return the number
* of times the initialization has been called (including this one) that have
* not subsequently been shutdown.
*
* @return the number of initializations of the library, or an error code.
*/
git_libgit2_init :: () -> s32 #foreign libgit2;

/**
* Shutdown the global state
*
* Clean up the global state and threading context after calling it as
* many times as `git_libgit2_init()` was called - it will return the
* number of remainining initializations that have not been shutdown
* (after this one).
*
* @return the number of remaining initializations of the library, or an
* error code.
*/
git_libgit2_shutdown :: () -> s32 #foreign libgit2;

/**
* Count the number of unique commits between two commit objects
*
* There is no need for branches containing the commits to have any
* upstream relationship, but it helps to think of one as a branch and
* the other as its upstream, the `ahead` and `behind` values will be
* what git would report for the branches.
*
* @param ahead number of unique from commits in `upstream`
* @param behind number of unique from commits in `local`
* @param repo the repository where the commits exist
* @param local the commit for local
* @param upstream the commit for upstream
* @return 0 or an error code.
*/
git_graph_ahead_behind :: (ahead: *u64, behind: *u64, repo: *git_repository, local: *git_oid, upstream: *git_oid) -> s32 #foreign libgit2;

/**
* Determine if a commit is the descendant of another commit.
*
* Note that a commit is not considered a descendant of itself, in contrast
* to `git merge-base --is-ancestor`.
*
* @param repo the repository where the commits exist
* @param commit a previously loaded commit
* @param ancestor a potential ancestor commit
* @return 1 if the given commit is a descendant of the potential ancestor,
* 0 if not, error code otherwise.
*/
git_graph_descendant_of :: (repo: *git_repository, commit: *git_oid, ancestor: *git_oid) -> s32 #foreign libgit2;

/**
* Determine if a commit is reachable from any of a list of commits by
* following parent edges.
*
* @param repo the repository where the commits exist
* @param commit a previously loaded commit
* @param descendant_array oids of the commits
* @param length the number of commits in the provided `descendant_array`
* @return 1 if the given commit is an ancestor of any of the given potential
* descendants, 0 if not, error code otherwise.
*/
git_graph_reachable_from_any :: (repo: *git_repository, commit: *git_oid, descendant_array: *git_oid, length: u64) -> s32 #foreign libgit2;

/**
* Add ignore rules for a repository.
*
* Excludesfile rules (i.e. .gitignore rules) are generally read from
* .gitignore files in the repository tree or from a shared system file
* only if a "core.excludesfile" config value is set.  The library also
* keeps a set of per-repository internal ignores that can be configured
* in-memory and will not persist.  This function allows you to add to
* that internal rules list.
*
* Example usage:
*
*     error = git_ignore_add_rule(myrepo, "*.c\ndir/\nFile with space\n");
*
* This would add three rules to the ignores.
*
* @param repo The repository to add ignore rules to.
* @param rules Text of rules, the contents to add on a .gitignore file.
*              It is okay to have multiple rules in the text; if so,
*              each rule should be terminated with a newline.
* @return 0 on success
*/
git_ignore_add_rule :: (repo: *git_repository, rules: *u8) -> s32 #foreign libgit2;

/**
* Clear ignore rules that were explicitly added.
*
* Resets to the default internal ignore rules.  This will not turn off
* rules in .gitignore files that actually exist in the filesystem.
*
* The default internal ignores ignore ".", ".." and ".git" entries.
*
* @param repo The repository to remove ignore rules from.
* @return 0 on success
*/
git_ignore_clear_internal_rules :: (repo: *git_repository) -> s32 #foreign libgit2;

/**
* Test if the ignore rules apply to a given path.
*
* This function checks the ignore rules to see if they would apply to the
* given file.  This indicates if the file would be ignored regardless of
* whether the file is already in the index or committed to the repository.
*
* One way to think of this is if you were to do "git check-ignore --no-index"
* on the given file, would it be shown or not?
*
* @param ignored boolean returning 0 if the file is not ignored, 1 if it is
* @param repo a repository object
* @param path the file to check ignores for, relative to the repo's workdir.
* @return 0 if ignore rules could be processed for the file (regardless
*         of whether it exists or not), or an error < 0 if they could not.
*/
git_ignore_path_is_ignored :: (ignored: *s32, repo: *git_repository, path: *u8) -> s32 #foreign libgit2;

/**
* Allocate a new mailmap object.
*
* This object is empty, so you'll have to add a mailmap file before you can do
* anything with it. The mailmap must be freed with 'git_mailmap_free'.
*
* @param out pointer to store the new mailmap
* @return 0 on success, or an error code
*/
git_mailmap_new :: (out: **git_mailmap) -> s32 #foreign libgit2;

/**
* Free the mailmap and its associated memory.
*
* @param mm the mailmap to free
*/
git_mailmap_free :: (mm: *git_mailmap) -> void #foreign libgit2;

/**
* Add a single entry to the given mailmap object. If the entry already exists,
* it will be replaced with the new entry.
*
* @param mm mailmap to add the entry to
* @param real_name the real name to use, or NULL
* @param real_email the real email to use, or NULL
* @param replace_name the name to replace, or NULL
* @param replace_email the email to replace
* @return 0 on success, or an error code
*/
git_mailmap_add_entry :: (mm: *git_mailmap, real_name: *u8, real_email: *u8, replace_name: *u8, replace_email: *u8) -> s32 #foreign libgit2;

/**
* Create a new mailmap instance containing a single mailmap file
*
* @param out pointer to store the new mailmap
* @param buf buffer to parse the mailmap from
* @param len the length of the input buffer
* @return 0 on success, or an error code
*/
git_mailmap_from_buffer :: (out: **git_mailmap, buf: *u8, len: u64) -> s32 #foreign libgit2;

/**
* Create a new mailmap instance from a repository, loading mailmap files based
* on the repository's configuration.
*
* Mailmaps are loaded in the following order:
*  1. '.mailmap' in the root of the repository's working directory, if present.
*  2. The blob object identified by the 'mailmap.blob' config entry, if set.
* 	   [NOTE: 'mailmap.blob' defaults to 'HEAD:.mailmap' in bare repositories]
*  3. The path in the 'mailmap.file' config entry, if set.
*
* @param out pointer to store the new mailmap
* @param repo repository to load mailmap information from
* @return 0 on success, or an error code
*/
git_mailmap_from_repository :: (out: **git_mailmap, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Resolve a name and email to the corresponding real name and email.
*
* The lifetime of the strings are tied to `mm`, `name`, and `email` parameters.
*
* @param real_name pointer to store the real name
* @param real_email pointer to store the real email
* @param mm the mailmap to perform a lookup with (may be NULL)
* @param name the name to look up
* @param email the email to look up
* @return 0 on success, or an error code
*/
git_mailmap_resolve :: (real_name: **u8, real_email: **u8, mm: *git_mailmap, name: *u8, email: *u8) -> s32 #foreign libgit2;

/**
* Resolve a signature to use real names and emails with a mailmap.
*
* Call `git_signature_free()` to free the data.
*
* @param out new signature
* @param mm mailmap to resolve with
* @param sig signature to resolve
* @return 0 or an error code
*/
git_mailmap_resolve_signature :: (out: **git_signature, mm: *git_mailmap, sig: *git_signature) -> s32 #foreign libgit2;

/**
* Clean up excess whitespace and make sure there is a trailing newline in the message.
*
* Optionally, it can remove lines which start with the comment character.
*
* @param out The user-allocated git_buf which will be filled with the
*     cleaned up message.
*
* @param message The message to be prettified.
*
* @param strip_comments Non-zero to remove comment lines, 0 to leave them in.
*
* @param comment_char Comment character. Lines starting with this character
* are considered to be comments and removed if `strip_comments` is non-zero.
*
* @return 0 or an error code.
*/
git_message_prettify :: (out: *git_buf, message: *u8, strip_comments: s32, comment_char: u8) -> s32 #foreign libgit2;

/**
* Represents a single git message trailer.
*/
git_message_trailer :: struct {
    key:   *u8;
    value: *u8;
}

/**
* Represents an array of git message trailers.
*
* Struct members under the private comment are private, subject to change
* and should not be used by callers.
*/
git_message_trailer_array :: struct {
    trailers:       *git_message_trailer;
    count:          u64;

    /* private */
    _trailer_block: *u8;
}

/**
* Parse trailers out of a message, filling the array pointed to by +arr+.
*
* Trailers are key/value pairs in the last paragraph of a message, not
* including any patches or conflicts that may be present.
*
* @param arr A pre-allocated git_message_trailer_array struct to be filled in
*            with any trailers found during parsing.
* @param message The message to be parsed
* @return 0 on success, or non-zero on error.
*/
git_message_trailers :: (arr: *git_message_trailer_array, message: *u8) -> s32 #foreign libgit2;

/**
* Clean's up any allocated memory in the git_message_trailer_array filled by
* a call to git_message_trailers.
*
* @param arr The trailer to free.
*/
git_message_trailer_array_free :: (arr: *git_message_trailer_array) -> void #foreign libgit2;

/**
* Callback for git_note_foreach.
*
* @param blob_id object id of the blob containing the message
* @param annotated_object_id the id of the object being annotated
* @param payload user-specified data to the foreach function
* @return 0 on success, or a negative number on failure
*/
git_note_foreach_cb :: #type (blob_id: *git_oid, annotated_object_id: *git_oid, payload: *void) -> s32 #c_call;

git_iterator :: struct {}
/**
* note iterator
*/
git_note_iterator :: git_iterator;

/**
* Creates a new iterator for notes
*
* The iterator must be freed manually by the user.
*
* @param out pointer to the iterator
* @param repo repository where to look up the note
* @param notes_ref canonical name of the reference to use (optional); defaults to
*                  "refs/notes/commits"
*
* @return 0 or an error code
*/
git_note_iterator_new :: (out: **git_note_iterator, repo: *git_repository, notes_ref: *u8) -> s32 #foreign libgit2;

/**
* Creates a new iterator for notes from a commit
*
* The iterator must be freed manually by the user.
*
* @param out pointer to the iterator
* @param notes_commit a pointer to the notes commit object
*
* @return 0 or an error code
*/
git_note_commit_iterator_new :: (out: **git_note_iterator, notes_commit: *git_commit) -> s32 #foreign libgit2;

/**
* Frees an git_note_iterator
*
* @param it pointer to the iterator
*/
git_note_iterator_free :: (it: *git_note_iterator) -> void #foreign libgit2;

/**
* Return the current item (note_id and annotated_id) and advance the iterator
* internally to the next value
*
* @param note_id id of blob containing the message
* @param annotated_id id of the git object being annotated
* @param it pointer to the iterator
*
* @return 0 (no error), GIT_ITEROVER (iteration is done) or an error code
*         (negative value)
*/
git_note_next :: (note_id: *git_oid, annotated_id: *git_oid, it: *git_note_iterator) -> s32 #foreign libgit2;

/**
* Read the note for an object
*
* The note must be freed manually by the user.
*
* @param out pointer to the read note; NULL in case of error
* @param repo repository where to look up the note
* @param notes_ref canonical name of the reference to use (optional); defaults to
*                  "refs/notes/commits"
* @param oid OID of the git object to read the note from
*
* @return 0 or an error code
*/
git_note_read :: (out: **git_note, repo: *git_repository, notes_ref: *u8, oid: *git_oid) -> s32 #foreign libgit2;

/**
* Read the note for an object from a note commit
*
* The note must be freed manually by the user.
*
* @param out pointer to the read note; NULL in case of error
* @param repo repository where to look up the note
* @param notes_commit a pointer to the notes commit object
* @param oid OID of the git object to read the note from
*
* @return 0 or an error code
*/
git_note_commit_read :: (out: **git_note, repo: *git_repository, notes_commit: *git_commit, oid: *git_oid) -> s32 #foreign libgit2;

/**
* Get the note author
*
* @param note the note
* @return the author
*/
git_note_author :: (note: *git_note) -> *git_signature #foreign libgit2;

/**
* Get the note committer
*
* @param note the note
* @return the committer
*/
git_note_committer :: (note: *git_note) -> *git_signature #foreign libgit2;

/**
* Get the note message
*
* @param note the note
* @return the note message
*/
git_note_message :: (note: *git_note) -> *u8 #foreign libgit2;

/**
* Get the note object's id
*
* @param note the note
* @return the note object's id
*/
git_note_id :: (note: *git_note) -> *git_oid #foreign libgit2;

/**
* Add a note for an object
*
* @param out pointer to store the OID (optional); NULL in case of error
* @param repo repository where to store the note
* @param notes_ref canonical name of the reference to use (optional);
*					defaults to "refs/notes/commits"
* @param author signature of the notes commit author
* @param committer signature of the notes commit committer
* @param oid OID of the git object to decorate
* @param note Content of the note to add for object oid
* @param force Overwrite existing note
*
* @return 0 or an error code
*/
git_note_create :: (out: *git_oid, repo: *git_repository, notes_ref: *u8, author: *git_signature, committer: *git_signature, oid: *git_oid, note: *u8, force: s32) -> s32 #foreign libgit2;

/**
* Add a note for an object from a commit
*
* This function will create a notes commit for a given object,
* the commit is a dangling commit, no reference is created.
*
* @param notes_commit_out pointer to store the commit (optional);
*					NULL in case of error
* @param notes_blob_out a point to the id of a note blob (optional)
* @param repo repository where the note will live
* @param parent Pointer to parent note
*					or NULL if this shall start a new notes tree
* @param author signature of the notes commit author
* @param committer signature of the notes commit committer
* @param oid OID of the git object to decorate
* @param note Content of the note to add for object oid
* @param allow_note_overwrite Overwrite existing note
*
* @return 0 or an error code
*/
git_note_commit_create :: (notes_commit_out: *git_oid, notes_blob_out: *git_oid, repo: *git_repository, parent: *git_commit, author: *git_signature, committer: *git_signature, oid: *git_oid, note: *u8, allow_note_overwrite: s32) -> s32 #foreign libgit2;

/**
* Remove the note for an object
*
* @param repo repository where the note lives
* @param notes_ref canonical name of the reference to use (optional);
*					defaults to "refs/notes/commits"
* @param author signature of the notes commit author
* @param committer signature of the notes commit committer
* @param oid OID of the git object to remove the note from
*
* @return 0 or an error code
*/
git_note_remove :: (repo: *git_repository, notes_ref: *u8, author: *git_signature, committer: *git_signature, oid: *git_oid) -> s32 #foreign libgit2;

/**
* Remove the note for an object
*
* @param notes_commit_out pointer to store the new notes commit (optional);
*					NULL in case of error.
*					When removing a note a new tree containing all notes
*					sans the note to be removed is created and a new commit
*					pointing to that tree is also created.
*					In the case where the resulting tree is an empty tree
*					a new commit pointing to this empty tree will be returned.
* @param repo repository where the note lives
* @param notes_commit a pointer to the notes commit object
* @param author signature of the notes commit author
* @param committer signature of the notes commit committer
* @param oid OID of the git object to remove the note from
*
* @return 0 or an error code
*/
git_note_commit_remove :: (notes_commit_out: *git_oid, repo: *git_repository, notes_commit: *git_commit, author: *git_signature, committer: *git_signature, oid: *git_oid) -> s32 #foreign libgit2;

/**
* Free a git_note object
*
* @param note git_note object
*/
git_note_free :: (note: *git_note) -> void #foreign libgit2;

/**
* Get the default notes reference for a repository
*
* @param out buffer in which to store the name of the default notes reference
* @param repo The Git repository
*
* @return 0 or an error code
*/
git_note_default_ref :: (out: *git_buf, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Loop over all the notes within a specified namespace
* and issue a callback for each one.
*
* @param repo Repository where to find the notes.
*
* @param notes_ref Reference to read from (optional); defaults to
*        "refs/notes/commits".
*
* @param note_cb Callback to invoke per found annotation.  Return non-zero
*        to stop looping.
*
* @param payload Extra parameter to callback function.
*
* @return 0 on success, non-zero callback return value, or error code
*/
git_note_foreach :: (repo: *git_repository, notes_ref: *u8, note_cb: git_note_foreach_cb, payload: *void) -> s32 #foreign libgit2;

/** Options for configuring a packfile object backend. */
git_odb_backend_pack_options :: struct {
    version:  u32; /**< version for the struct */

    /**
    * Type of object IDs to use for this object database, or
    * 0 for default (currently SHA1).
    */
    oid_type: git_oid_t;
}

git_odb_backend_loose_flag_t :: enum s32 {
    GIT_ODB_BACKEND_LOOSE_FSYNC :: 1;
}

/** Options for configuring a loose object backend. */
git_odb_backend_loose_options :: struct {
    version:           u32; /**< version for the struct */

    /** A combination of the `git_odb_backend_loose_flag_t` types. */
    flags:             u32;

    /**
    * zlib compression level to use (0-9), where 1 is the fastest
    * at the expense of larger files, and 9 produces the best
    * compression at the expense of speed.  0 indicates that no
    * compression should be performed.  -1 is the default (currently
    * optimizing for speed).
    */
    compression_level: s32;

    /** Permissions to use creating a directory or 0 for defaults */
    dir_mode:          u32;

    /** Permissions to use creating a file or 0 for defaults */
    file_mode:         u32;

    /**
    * Type of object IDs to use for this object database, or
    * 0 for default (currently SHA1).
    */
    oid_type:          git_oid_t;
}

/**
* Create a backend for a directory containing packfiles.
*
* @param[out] out location to store the odb backend pointer
* @param objects_dir the Git repository's objects directory
* @return 0 or an error code
*/
git_odb_backend_pack :: (out: **git_odb_backend, objects_dir: *u8) -> s32 #foreign libgit2;

/**
* Create a backend out of a single packfile
*
* This can be useful for inspecting the contents of a single
* packfile.
*
* @param[out] out location to store the odb backend pointer
* @param index_file path to the packfile's .idx file
* @return 0 or an error code
*/
git_odb_backend_one_pack :: (out: **git_odb_backend, index_file: *u8) -> s32 #foreign libgit2;

/**
* Create a backend for loose objects
*
* @param[out] out location to store the odb backend pointer
* @param objects_dir the Git repository's objects directory
* @param compression_level zlib compression level (0-9), or -1 for the default
* @param do_fsync if non-zero, perform an fsync on write
* @param dir_mode permission to use when creating directories, or 0 for default
* @param file_mode permission to use when creating directories, or 0 for default
* @return 0 or an error code
*/
git_odb_backend_loose :: (out: **git_odb_backend, objects_dir: *u8, compression_level: s32, do_fsync: s32, dir_mode: u32, file_mode: u32) -> s32 #foreign libgit2;

/** Streaming mode */
git_odb_stream_t :: enum s32 {
    RDONLY :: 2;
    WRONLY :: 4;
    RW     :: 6;
}

/**
* A stream to read/write from a backend.
*
* This represents a stream of data being written to or read from a
* backend. When writing, the frontend functions take care of
* calculating the object's id and all `finalize_write` needs to do is
* store the object with the id it is passed.
*/
git_odb_stream :: struct {
    backend:        *git_odb_backend;
    mode:           u32;
    hash_ctx:       *void;

    declared_size:  git_object_size_t;
    received_bytes: git_object_size_t;

    /**
    * Write at most `len` bytes into `buffer` and advance the stream.
    */
    read:           #type (stream: *git_odb_stream, buffer: *u8, len: u64) -> s32 #c_call;

    /**
    * Write `len` bytes from `buffer` into the stream.
    */
    write:          #type (stream: *git_odb_stream, buffer: *u8, len: u64) -> s32 #c_call;

    /**
    * Store the contents of the stream as an object with the id
    * specified in `oid`.
    *
    * This method might not be invoked if:
    * - an error occurs earlier with the `write` callback,
    * - the object referred to by `oid` already exists in any backend, or
    * - the final number of received bytes differs from the size declared
    *   with `git_odb_open_wstream()`
    */
    finalize_write: #type (stream: *git_odb_stream, oid: *git_oid) -> s32 #c_call;

    /**
    * Free the stream's memory.
    *
    * This method might be called without a call to `finalize_write` if
    * an error occurs or if the object is already present in the ODB.
    */
    free:           #type (stream: *git_odb_stream) -> void #c_call;
}

/** A stream to write a pack file to the ODB */
git_odb_writepack :: struct {
    backend: *git_odb_backend;

    append:  #type (writepack: *git_odb_writepack, data: *void, size: u64, stats: *git_indexer_progress) -> s32 #c_call;
    commit:  #type (writepack: *git_odb_writepack, stats: *git_indexer_progress) -> s32 #c_call;
    free:    #type (writepack: *git_odb_writepack) -> void #c_call;
}

git_patch :: struct {}

/**
* Get the repository associated with this patch. May be NULL.
*
* @param patch the patch
* @return a pointer to the repository
*/
git_patch_owner :: (patch: *git_patch) -> *git_repository #foreign libgit2;

/**
* Return a patch for an entry in the diff list.
*
* The `git_patch` is a newly created object contains the text diffs
* for the delta.  You have to call `git_patch_free()` when you are
* done with it.  You can use the patch object to loop over all the hunks
* and lines in the diff of the one delta.
*
* For an unchanged file or a binary file, no `git_patch` will be
* created, the output will be set to NULL, and the `binary` flag will be
* set true in the `git_diff_delta` structure.
*
* It is okay to pass NULL for either of the output parameters; if you pass
* NULL for the `git_patch`, then the text diff will not be calculated.
*
* @param out Output parameter for the delta patch object
* @param diff Diff list object
* @param idx Index into diff list
* @return 0 on success, other value < 0 on error
*/
git_patch_from_diff :: (out: **git_patch, diff: *git_diff, idx: u64) -> s32 #foreign libgit2;

/**
* Directly generate a patch from the difference between two blobs.
*
* This is just like `git_diff_blobs()` except it generates a patch object
* for the difference instead of directly making callbacks.  You can use the
* standard `git_patch` accessor functions to read the patch data, and
* you must call `git_patch_free()` on the patch when done.
*
* @param out The generated patch; NULL on error
* @param old_blob Blob for old side of diff, or NULL for empty blob
* @param old_as_path Treat old blob as if it had this filename; can be NULL
* @param new_blob Blob for new side of diff, or NULL for empty blob
* @param new_as_path Treat new blob as if it had this filename; can be NULL
* @param opts Options for diff, or NULL for default options
* @return 0 on success or error code < 0
*/
git_patch_from_blobs :: (out: **git_patch, old_blob: *git_blob, old_as_path: *u8, new_blob: *git_blob, new_as_path: *u8, opts: *git_diff_options) -> s32 #foreign libgit2;

/**
* Directly generate a patch from the difference between a blob and a buffer.
*
* This is just like `git_diff_blob_to_buffer()` except it generates a patch
* object for the difference instead of directly making callbacks.  You can
* use the standard `git_patch` accessor functions to read the patch
* data, and you must call `git_patch_free()` on the patch when done.
*
* @param out The generated patch; NULL on error
* @param old_blob Blob for old side of diff, or NULL for empty blob
* @param old_as_path Treat old blob as if it had this filename; can be NULL
* @param buffer Raw data for new side of diff, or NULL for empty
* @param buffer_len Length of raw data for new side of diff
* @param buffer_as_path Treat buffer as if it had this filename; can be NULL
* @param opts Options for diff, or NULL for default options
* @return 0 on success or error code < 0
*/
git_patch_from_blob_and_buffer :: (out: **git_patch, old_blob: *git_blob, old_as_path: *u8, buffer: *void, buffer_len: u64, buffer_as_path: *u8, opts: *git_diff_options) -> s32 #foreign libgit2;

/**
* Directly generate a patch from the difference between two buffers.
*
* This is just like `git_diff_buffers()` except it generates a patch
* object for the difference instead of directly making callbacks.  You can
* use the standard `git_patch` accessor functions to read the patch
* data, and you must call `git_patch_free()` on the patch when done.
*
* @param out The generated patch; NULL on error
* @param old_buffer Raw data for old side of diff, or NULL for empty
* @param old_len Length of the raw data for old side of the diff
* @param old_as_path Treat old buffer as if it had this filename; can be NULL
* @param new_buffer Raw data for new side of diff, or NULL for empty
* @param new_len Length of raw data for new side of diff
* @param new_as_path Treat buffer as if it had this filename; can be NULL
* @param opts Options for diff, or NULL for default options
* @return 0 on success or error code < 0
*/
git_patch_from_buffers :: (out: **git_patch, old_buffer: *void, old_len: u64, old_as_path: *u8, new_buffer: *void, new_len: u64, new_as_path: *u8, opts: *git_diff_options) -> s32 #foreign libgit2;

/**
* Free a git_patch object.
*
* @param patch The patch to free.
*/
git_patch_free :: (patch: *git_patch) -> void #foreign libgit2;

/**
* Get the delta associated with a patch.  This delta points to internal
* data and you do not have to release it when you are done with it.
*
* @param patch The patch in which to get the delta.
* @return The delta associated with the patch.
*/
git_patch_get_delta :: (patch: *git_patch) -> *git_diff_delta #foreign libgit2;

/**
* Get the number of hunks in a patch
*
* @param patch The patch in which to get the number of hunks.
* @return The number of hunks of the patch.
*/
git_patch_num_hunks :: (patch: *git_patch) -> u64 #foreign libgit2;

/**
* Get line counts of each type in a patch.
*
* This helps imitate a diff --numstat type of output.  For that purpose,
* you only need the `total_additions` and `total_deletions` values, but we
* include the `total_context` line count in case you want the total number
* of lines of diff output that will be generated.
*
* All outputs are optional. Pass NULL if you don't need a particular count.
*
* @param total_context Count of context lines in output, can be NULL.
* @param total_additions Count of addition lines in output, can be NULL.
* @param total_deletions Count of deletion lines in output, can be NULL.
* @param patch The git_patch object
* @return 0 on success, <0 on error
*/
git_patch_line_stats :: (total_context: *u64, total_additions: *u64, total_deletions: *u64, patch: *git_patch) -> s32 #foreign libgit2;

/**
* Get the information about a hunk in a patch
*
* Given a patch and a hunk index into the patch, this returns detailed
* information about that hunk.  Any of the output pointers can be passed
* as NULL if you don't care about that particular piece of information.
*
* @param out Output pointer to git_diff_hunk of hunk
* @param lines_in_hunk Output count of total lines in this hunk
* @param patch Input pointer to patch object
* @param hunk_idx Input index of hunk to get information about
* @return 0 on success, GIT_ENOTFOUND if hunk_idx out of range, <0 on error
*/
git_patch_get_hunk :: (out: **git_diff_hunk, lines_in_hunk: *u64, patch: *git_patch, hunk_idx: u64) -> s32 #foreign libgit2;

/**
* Get the number of lines in a hunk.
*
* @param patch The git_patch object
* @param hunk_idx Index of the hunk
* @return Number of lines in hunk or GIT_ENOTFOUND if invalid hunk index
*/
git_patch_num_lines_in_hunk :: (patch: *git_patch, hunk_idx: u64) -> s32 #foreign libgit2;

/**
* Get data about a line in a hunk of a patch.
*
* Given a patch, a hunk index, and a line index in the hunk, this
* will return a lot of details about that line.  If you pass a hunk
* index larger than the number of hunks or a line index larger than
* the number of lines in the hunk, this will return -1.
*
* @param out The git_diff_line data for this line
* @param patch The patch to look in
* @param hunk_idx The index of the hunk
* @param line_of_hunk The index of the line in the hunk
* @return 0 on success, <0 on failure
*/
git_patch_get_line_in_hunk :: (out: **git_diff_line, patch: *git_patch, hunk_idx: u64, line_of_hunk: u64) -> s32 #foreign libgit2;

/**
* Look up size of patch diff data in bytes
*
* This returns the raw size of the patch data.  This only includes the
* actual data from the lines of the diff, not the file or hunk headers.
*
* If you pass `include_context` as true (non-zero), this will be the size
* of all of the diff output; if you pass it as false (zero), this will
* only include the actual changed lines (as if `context_lines` was 0).
*
* @param patch A git_patch representing changes to one file
* @param include_context Include context lines in size if non-zero
* @param include_hunk_headers Include hunk header lines if non-zero
* @param include_file_headers Include file header lines if non-zero
* @return The number of bytes of data
*/
git_patch_size :: (patch: *git_patch, include_context: s32, include_hunk_headers: s32, include_file_headers: s32) -> u64 #foreign libgit2;

/**
* Serialize the patch to text via callback.
*
* Returning a non-zero value from the callback will terminate the iteration
* and return that value to the caller.
*
* @param patch A git_patch representing changes to one file
* @param print_cb Callback function to output lines of the patch.  Will be
*                 called for file headers, hunk headers, and diff lines.
* @param payload Reference pointer that will be passed to your callbacks.
* @return 0 on success, non-zero callback return value, or error code
*/
git_patch_print :: (patch: *git_patch, print_cb: git_diff_line_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Get the content of a patch as a single diff text.
*
* @param out The git_buf to be filled in
* @param patch A git_patch representing changes to one file
* @return 0 on success, <0 on failure.
*/
git_patch_to_buf :: (out: *git_buf, patch: *git_patch) -> s32 #foreign libgit2;

git_pathspec :: struct {}

git_pathspec_match_list :: struct {}

/**
* Options controlling how pathspec match should be executed
*/
git_pathspec_flag_t :: enum s32 {
    DEFAULT        :: 0;

    IGNORE_CASE    :: 1;

    USE_CASE       :: 2;

    NO_GLOB        :: 4;

    NO_MATCH_ERROR :: 8;

    FIND_FAILURES  :: 16;

    FAILURES_ONLY  :: 32;
}

/**
* Compile a pathspec
*
* @param out Output of the compiled pathspec
* @param pathspec A git_strarray of the paths to match
* @return 0 on success, <0 on failure
*/
git_pathspec_new :: (out: **git_pathspec, pathspec: *git_strarray) -> s32 #foreign libgit2;

/**
* Free a pathspec
*
* @param ps The compiled pathspec
*/
git_pathspec_free :: (ps: *git_pathspec) -> void #foreign libgit2;

/**
* Try to match a path against a pathspec
*
* Unlike most of the other pathspec matching functions, this will not
* fall back on the native case-sensitivity for your platform.  You must
* explicitly pass flags to control case sensitivity or else this will
* fall back on being case sensitive.
*
* @param ps The compiled pathspec
* @param flags Combination of git_pathspec_flag_t options to control match
* @param path The pathname to attempt to match
* @return 1 is path matches spec, 0 if it does not
*/
git_pathspec_matches_path :: (ps: *git_pathspec, flags: u32, path: *u8) -> s32 #foreign libgit2;

/**
* Match a pathspec against the working directory of a repository.
*
* This matches the pathspec against the current files in the working
* directory of the repository.  It is an error to invoke this on a bare
* repo.  This handles git ignores (i.e. ignored files will not be
* considered to match the `pathspec` unless the file is tracked in the
* index).
*
* If `out` is not NULL, this returns a `git_patchspec_match_list`.  That
* contains the list of all matched filenames (unless you pass the
* `GIT_PATHSPEC_FAILURES_ONLY` flag) and may also contain the list of
* pathspecs with no match (if you used the `GIT_PATHSPEC_FIND_FAILURES`
* flag).  You must call `git_pathspec_match_list_free()` on this object.
*
* @param out Output list of matches; pass NULL to just get return value
* @param repo The repository in which to match; bare repo is an error
* @param flags Combination of git_pathspec_flag_t options to control match
* @param ps Pathspec to be matched
* @return 0 on success, -1 on error, GIT_ENOTFOUND if no matches and
*         the GIT_PATHSPEC_NO_MATCH_ERROR flag was given
*/
git_pathspec_match_workdir :: (out: **git_pathspec_match_list, repo: *git_repository, flags: u32, ps: *git_pathspec) -> s32 #foreign libgit2;

/**
* Match a pathspec against entries in an index.
*
* This matches the pathspec against the files in the repository index.
*
* NOTE: At the moment, the case sensitivity of this match is controlled
* by the current case-sensitivity of the index object itself and the
* USE_CASE and IGNORE_CASE flags will have no effect.  This behavior will
* be corrected in a future release.
*
* If `out` is not NULL, this returns a `git_patchspec_match_list`.  That
* contains the list of all matched filenames (unless you pass the
* `GIT_PATHSPEC_FAILURES_ONLY` flag) and may also contain the list of
* pathspecs with no match (if you used the `GIT_PATHSPEC_FIND_FAILURES`
* flag).  You must call `git_pathspec_match_list_free()` on this object.
*
* @param out Output list of matches; pass NULL to just get return value
* @param index The index to match against
* @param flags Combination of git_pathspec_flag_t options to control match
* @param ps Pathspec to be matched
* @return 0 on success, -1 on error, GIT_ENOTFOUND if no matches and
*         the GIT_PATHSPEC_NO_MATCH_ERROR flag is used
*/
git_pathspec_match_index :: (out: **git_pathspec_match_list, index: *git_index, flags: u32, ps: *git_pathspec) -> s32 #foreign libgit2;

/**
* Match a pathspec against files in a tree.
*
* This matches the pathspec against the files in the given tree.
*
* If `out` is not NULL, this returns a `git_patchspec_match_list`.  That
* contains the list of all matched filenames (unless you pass the
* `GIT_PATHSPEC_FAILURES_ONLY` flag) and may also contain the list of
* pathspecs with no match (if you used the `GIT_PATHSPEC_FIND_FAILURES`
* flag).  You must call `git_pathspec_match_list_free()` on this object.
*
* @param out Output list of matches; pass NULL to just get return value
* @param tree The root-level tree to match against
* @param flags Combination of git_pathspec_flag_t options to control match
* @param ps Pathspec to be matched
* @return 0 on success, -1 on error, GIT_ENOTFOUND if no matches and
*         the GIT_PATHSPEC_NO_MATCH_ERROR flag is used
*/
git_pathspec_match_tree :: (out: **git_pathspec_match_list, tree: *git_tree, flags: u32, ps: *git_pathspec) -> s32 #foreign libgit2;

/**
* Match a pathspec against files in a diff list.
*
* This matches the pathspec against the files in the given diff list.
*
* If `out` is not NULL, this returns a `git_patchspec_match_list`.  That
* contains the list of all matched filenames (unless you pass the
* `GIT_PATHSPEC_FAILURES_ONLY` flag) and may also contain the list of
* pathspecs with no match (if you used the `GIT_PATHSPEC_FIND_FAILURES`
* flag).  You must call `git_pathspec_match_list_free()` on this object.
*
* @param out Output list of matches; pass NULL to just get return value
* @param diff A generated diff list
* @param flags Combination of git_pathspec_flag_t options to control match
* @param ps Pathspec to be matched
* @return 0 on success, -1 on error, GIT_ENOTFOUND if no matches and
*         the GIT_PATHSPEC_NO_MATCH_ERROR flag is used
*/
git_pathspec_match_diff :: (out: **git_pathspec_match_list, diff: *git_diff, flags: u32, ps: *git_pathspec) -> s32 #foreign libgit2;

/**
* Free memory associates with a git_pathspec_match_list
*
* @param m The git_pathspec_match_list to be freed
*/
git_pathspec_match_list_free :: (m: *git_pathspec_match_list) -> void #foreign libgit2;

/**
* Get the number of items in a match list.
*
* @param m The git_pathspec_match_list object
* @return Number of items in match list
*/
git_pathspec_match_list_entrycount :: (m: *git_pathspec_match_list) -> u64 #foreign libgit2;

/**
* Get a matching filename by position.
*
* This routine cannot be used if the match list was generated by
* `git_pathspec_match_diff`.  If so, it will always return NULL.
*
* @param m The git_pathspec_match_list object
* @param pos The index into the list
* @return The filename of the match
*/
git_pathspec_match_list_entry :: (m: *git_pathspec_match_list, pos: u64) -> *u8 #foreign libgit2;

/**
* Get a matching diff delta by position.
*
* This routine can only be used if the match list was generated by
* `git_pathspec_match_diff`.  Otherwise it will always return NULL.
*
* @param m The git_pathspec_match_list object
* @param pos The index into the list
* @return The filename of the match
*/
git_pathspec_match_list_diff_entry :: (m: *git_pathspec_match_list, pos: u64) -> *git_diff_delta #foreign libgit2;

/**
* Get the number of pathspec items that did not match.
*
* This will be zero unless you passed GIT_PATHSPEC_FIND_FAILURES when
* generating the git_pathspec_match_list.
*
* @param m The git_pathspec_match_list object
* @return Number of items in original pathspec that had no matches
*/
git_pathspec_match_list_failed_entrycount :: (m: *git_pathspec_match_list) -> u64 #foreign libgit2;

/**
* Get an original pathspec string that had no matches.
*
* This will be return NULL for positions out of range.
*
* @param m The git_pathspec_match_list object
* @param pos The index into the failed items
* @return The pathspec pattern that didn't match anything
*/
git_pathspec_match_list_failed_entry :: (m: *git_pathspec_match_list, pos: u64) -> *u8 #foreign libgit2;

/**
* Create a new reference database with no backends.
*
* Before the Ref DB can be used for read/writing, a custom database
* backend must be manually set using `git_refdb_set_backend()`
*
* @param out location to store the database pointer, if opened.
*			Set to NULL if the open failed.
* @param repo the repository
* @return 0 or an error code
*/
git_refdb_new :: (out: **git_refdb, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Create a new reference database and automatically add
* the default backends:
*
*  - git_refdb_dir: read and write loose and packed refs
*      from disk, assuming the repository dir as the folder
*
* @param out location to store the database pointer, if opened.
*			Set to NULL if the open failed.
* @param repo the repository
* @return 0 or an error code
*/
git_refdb_open :: (out: **git_refdb, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Suggests that the given refdb compress or optimize its references.
* This mechanism is implementation specific.  For on-disk reference
* databases, for example, this may pack all loose references.
*
* @param refdb The reference database to optimize.
* @return 0 or an error code.
*/
git_refdb_compress :: (refdb: *git_refdb) -> s32 #foreign libgit2;

/**
* Close an open reference database.
*
* @param refdb reference database pointer or NULL
*/
git_refdb_free :: (refdb: *git_refdb) -> void #foreign libgit2;

/**
* Read the reflog for the given reference
*
* If there is no reflog file for the given
* reference yet, an empty reflog object will
* be returned.
*
* The reflog must be freed manually by using
* git_reflog_free().
*
* @param out pointer to reflog
* @param repo the repository
* @param name reference to look up
* @return 0 or an error code
*/
git_reflog_read :: (out: **git_reflog, repo: *git_repository, name: *u8) -> s32 #foreign libgit2;

/**
* Write an existing in-memory reflog object back to disk
* using an atomic file lock.
*
* @param reflog an existing reflog object
* @return 0 or an error code
*/
git_reflog_write :: (reflog: *git_reflog) -> s32 #foreign libgit2;

/**
* Add a new entry to the in-memory reflog.
*
* `msg` is optional and can be NULL.
*
* @param reflog an existing reflog object
* @param id the OID the reference is now pointing to
* @param committer the signature of the committer
* @param msg the reflog message
* @return 0 or an error code
*/
git_reflog_append :: (reflog: *git_reflog, id: *git_oid, committer: *git_signature, msg: *u8) -> s32 #foreign libgit2;

/**
* Rename a reflog
*
* The reflog to be renamed is expected to already exist
*
* The new name will be checked for validity.
* See `git_reference_create_symbolic()` for rules about valid names.
*
* @param repo the repository
* @param old_name the old name of the reference
* @param name the new name of the reference
* @return 0 on success, GIT_EINVALIDSPEC or an error code
*/
git_reflog_rename :: (repo: *git_repository, old_name: *u8, name: *u8) -> s32 #foreign libgit2;

/**
* Delete the reflog for the given reference
*
* @param repo the repository
* @param name the reflog to delete
* @return 0 or an error code
*/
git_reflog_delete :: (repo: *git_repository, name: *u8) -> s32 #foreign libgit2;

/**
* Get the number of log entries in a reflog
*
* @param reflog the previously loaded reflog
* @return the number of log entries
*/
git_reflog_entrycount :: (reflog: *git_reflog) -> u64 #foreign libgit2;

/**
* Lookup an entry by its index
*
* Requesting the reflog entry with an index of 0 (zero) will
* return the most recently created entry.
*
* @param reflog a previously loaded reflog
* @param idx the position of the entry to lookup. Should be greater than or
* equal to 0 (zero) and less than `git_reflog_entrycount()`.
* @return the entry; NULL if not found
*/
git_reflog_entry_byindex :: (reflog: *git_reflog, idx: u64) -> *git_reflog_entry #foreign libgit2;

/**
* Remove an entry from the reflog by its index
*
* To ensure there's no gap in the log history, set `rewrite_previous_entry`
* param value to 1. When deleting entry `n`, member old_oid of entry `n-1`
* (if any) will be updated with the value of member new_oid of entry `n+1`.
*
* @param reflog a previously loaded reflog.
*
* @param idx the position of the entry to remove. Should be greater than or
* equal to 0 (zero) and less than `git_reflog_entrycount()`.
*
* @param rewrite_previous_entry 1 to rewrite the history; 0 otherwise.
*
* @return 0 on success, GIT_ENOTFOUND if the entry doesn't exist
* or an error code.
*/
git_reflog_drop :: (reflog: *git_reflog, idx: u64, rewrite_previous_entry: s32) -> s32 #foreign libgit2;

/**
* Get the old oid
*
* @param entry a reflog entry
* @return the old oid
*/
git_reflog_entry_id_old :: (entry: *git_reflog_entry) -> *git_oid #foreign libgit2;

/**
* Get the new oid
*
* @param entry a reflog entry
* @return the new oid at this time
*/
git_reflog_entry_id_new :: (entry: *git_reflog_entry) -> *git_oid #foreign libgit2;

/**
* Get the committer of this entry
*
* @param entry a reflog entry
* @return the committer
*/
git_reflog_entry_committer :: (entry: *git_reflog_entry) -> *git_signature #foreign libgit2;

/**
* Get the log message
*
* @param entry a reflog entry
* @return the log msg
*/
git_reflog_entry_message :: (entry: *git_reflog_entry) -> *u8 #foreign libgit2;

/**
* Free the reflog
*
* @param reflog reflog to free
*/
git_reflog_free :: (reflog: *git_reflog) -> void #foreign libgit2;

/**
* Kinds of reset operation
*/
git_reset_t :: enum s32 {
    SOFT  :: 1;
    MIXED :: 2;
    HARD  :: 3;
}

/**
* Sets the current head to the specified commit oid and optionally
* resets the index and working tree to match.
*
* SOFT reset means the Head will be moved to the commit.
*
* MIXED reset will trigger a SOFT reset, plus the index will be replaced
* with the content of the commit tree.
*
* HARD reset will trigger a MIXED reset and the working directory will be
* replaced with the content of the index.  (Untracked and ignored files
* will be left alone, however.)
*
* TODO: Implement remaining kinds of resets.
*
* @param repo Repository where to perform the reset operation.
*
* @param target Committish to which the Head should be moved to. This object
* must belong to the given `repo` and can either be a git_commit or a
* git_tag. When a git_tag is being passed, it should be dereferenceable
* to a git_commit which oid will be used as the target of the branch.
*
* @param reset_type Kind of reset operation to perform.
*
* @param checkout_opts Optional checkout options to be used for a HARD reset.
* The checkout_strategy field will be overridden (based on reset_type).
* This parameter can be used to propagate notify and progress callbacks.
*
* @return 0 on success or an error code
*/
git_reset :: (repo: *git_repository, target: *git_object, reset_type: git_reset_t, checkout_opts: *git_checkout_options) -> s32 #foreign libgit2;

/**
* Sets the current head to the specified commit oid and optionally
* resets the index and working tree to match.
*
* This behaves like `git_reset()` but takes an annotated commit,
* which lets you specify which extended sha syntax string was
* specified by a user, allowing for more exact reflog messages.
*
* See the documentation for `git_reset()`.
*
* @param repo Repository where to perform the reset operation.
*
* @param target Annotated commit to which the Head should be moved to.
* This object must belong to the given `repo`, it will be dereferenced
* to a git_commit which oid will be used as the target of the branch.
*
* @param reset_type Kind of reset operation to perform.
*
* @param checkout_opts Optional checkout options to be used for a HARD reset.
* The checkout_strategy field will be overridden (based on reset_type).
* This parameter can be used to propagate notify and progress callbacks.
*
* @return 0 on success or an error code
*/
git_reset_from_annotated :: (repo: *git_repository, target: *git_annotated_commit, reset_type: git_reset_t, checkout_opts: *git_checkout_options) -> s32 #foreign libgit2;

/**
* Updates some entries in the index from the target commit tree.
*
* The scope of the updated entries is determined by the paths
* being passed in the `pathspec` parameters.
*
* Passing a NULL `target` will result in removing
* entries in the index matching the provided pathspecs.
*
* @param repo Repository where to perform the reset operation.
*
* @param target The committish which content will be used to reset the content
* of the index.
*
* @param pathspecs List of pathspecs to operate on.
*
* @return 0 on success or an error code < 0
*/
git_reset_default :: (repo: *git_repository, target: *git_object, pathspecs: *git_strarray) -> s32 #foreign libgit2;

/**
* Flags to specify the sorting which a revwalk should perform.
*/
git_sort_t :: enum s32 {
    NONE        :: 0;

    TOPOLOGICAL :: 1;

    TIME        :: 2;

    REVERSE     :: 4;
}

/**
* Allocate a new revision walker to iterate through a repo.
*
* This revision walker uses a custom memory pool and an internal
* commit cache, so it is relatively expensive to allocate.
*
* For maximum performance, this revision walker should be
* reused for different walks.
*
* This revision walker is *not* thread safe: it may only be
* used to walk a repository on a single thread; however,
* it is possible to have several revision walkers in
* several different threads walking the same repository.
*
* @param out pointer to the new revision walker
* @param repo the repo to walk through
* @return 0 or an error code
*/
git_revwalk_new :: (out: **git_revwalk, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Reset the revision walker for reuse.
*
* This will clear all the pushed and hidden commits, and
* leave the walker in a blank state (just like at
* creation) ready to receive new commit pushes and
* start a new walk.
*
* The revision walk is automatically reset when a walk
* is over.
*
* @param walker handle to reset.
* @return 0 or an error code
*/
git_revwalk_reset :: (walker: *git_revwalk) -> s32 #foreign libgit2;

/**
* Add a new root for the traversal
*
* The pushed commit will be marked as one of the roots from which to
* start the walk. This commit may not be walked if it or a child is
* hidden.
*
* At least one commit must be pushed onto the walker before a walk
* can be started.
*
* The given id must belong to a committish on the walked
* repository.
*
* @param walk the walker being used for the traversal.
* @param id the oid of the commit to start from.
* @return 0 or an error code
*/
git_revwalk_push :: (walk: *git_revwalk, id: *git_oid) -> s32 #foreign libgit2;

/**
* Push matching references
*
* The OIDs pointed to by the references that match the given glob
* pattern will be pushed to the revision walker.
*
* A leading 'refs/' is implied if not present as well as a trailing
* '/\*' if the glob lacks '?', '\*' or '['.
*
* Any references matching this glob which do not point to a
* committish will be ignored.
*
* @param walk the walker being used for the traversal
* @param glob the glob pattern references should match
* @return 0 or an error code
*/
git_revwalk_push_glob :: (walk: *git_revwalk, glob: *u8) -> s32 #foreign libgit2;

/**
* Push the repository's HEAD
*
* @param walk the walker being used for the traversal
* @return 0 or an error code
*/
git_revwalk_push_head :: (walk: *git_revwalk) -> s32 #foreign libgit2;

/**
* Mark a commit (and its ancestors) uninteresting for the output.
*
* The given id must belong to a committish on the walked
* repository.
*
* The resolved commit and all its parents will be hidden from the
* output on the revision walk.
*
* @param walk the walker being used for the traversal.
* @param commit_id the oid of commit that will be ignored during the traversal
* @return 0 or an error code
*/
git_revwalk_hide :: (walk: *git_revwalk, commit_id: *git_oid) -> s32 #foreign libgit2;

/**
* Hide matching references.
*
* The OIDs pointed to by the references that match the given glob
* pattern and their ancestors will be hidden from the output on the
* revision walk.
*
* A leading 'refs/' is implied if not present as well as a trailing
* '/\*' if the glob lacks '?', '\*' or '['.
*
* Any references matching this glob which do not point to a
* committish will be ignored.
*
* @param walk the walker being used for the traversal
* @param glob the glob pattern references should match
* @return 0 or an error code
*/
git_revwalk_hide_glob :: (walk: *git_revwalk, glob: *u8) -> s32 #foreign libgit2;

/**
* Hide the repository's HEAD
*
* @param walk the walker being used for the traversal
* @return 0 or an error code
*/
git_revwalk_hide_head :: (walk: *git_revwalk) -> s32 #foreign libgit2;

/**
* Push the OID pointed to by a reference
*
* The reference must point to a committish.
*
* @param walk the walker being used for the traversal
* @param refname the reference to push
* @return 0 or an error code
*/
git_revwalk_push_ref :: (walk: *git_revwalk, refname: *u8) -> s32 #foreign libgit2;

/**
* Hide the OID pointed to by a reference
*
* The reference must point to a committish.
*
* @param walk the walker being used for the traversal
* @param refname the reference to hide
* @return 0 or an error code
*/
git_revwalk_hide_ref :: (walk: *git_revwalk, refname: *u8) -> s32 #foreign libgit2;

/**
* Get the next commit from the revision walk.
*
* The initial call to this method is *not* blocking when
* iterating through a repo with a time-sorting mode.
*
* Iterating with Topological or inverted modes makes the initial
* call blocking to preprocess the commit list, but this block should be
* mostly unnoticeable on most repositories (topological preprocessing
* times at 0.3s on the git.git repo).
*
* The revision walker is reset when the walk is over.
*
* @param out Pointer where to store the oid of the next commit
* @param walk the walker to pop the commit from.
* @return 0 if the next commit was found;
*	GIT_ITEROVER if there are no commits left to iterate
*/
git_revwalk_next :: (out: *git_oid, walk: *git_revwalk) -> s32 #foreign libgit2;

/**
* Change the sorting mode when iterating through the
* repository's contents.
*
* Changing the sorting mode resets the walker.
*
* @param walk the walker being used for the traversal.
* @param sort_mode combination of GIT_SORT_XXX flags
* @return 0 or an error code
*/
git_revwalk_sorting :: (walk: *git_revwalk, sort_mode: u32) -> s32 #foreign libgit2;

/**
* Push and hide the respective endpoints of the given range.
*
* The range should be of the form
*   <commit>..<commit>
* where each <commit> is in the form accepted by 'git_revparse_single'.
* The left-hand commit will be hidden and the right-hand commit pushed.
*
* @param walk the walker being used for the traversal
* @param range the range
* @return 0 or an error code
*
*/
git_revwalk_push_range :: (walk: *git_revwalk, range: *u8) -> s32 #foreign libgit2;

/**
* Simplify the history by first-parent
*
* No parents other than the first for each commit will be enqueued.
*
* @param walk The revision walker.
* @return 0 or an error code
*/
git_revwalk_simplify_first_parent :: (walk: *git_revwalk) -> s32 #foreign libgit2;

/**
* Free a revision walker previously allocated.
*
* @param walk traversal handle to close. If NULL nothing occurs.
*/
git_revwalk_free :: (walk: *git_revwalk) -> void #foreign libgit2;

/**
* Return the repository on which this walker
* is operating.
*
* @param walk the revision walker
* @return the repository being walked
*/
git_revwalk_repository :: (walk: *git_revwalk) -> *git_repository #foreign libgit2;

/**
* This is a callback function that user can provide to hide a
* commit and its parents. If the callback function returns non-zero value,
* then this commit and its parents will be hidden.
*
* @param commit_id oid of Commit
* @param payload User-specified pointer to data to be passed as data payload
* @return non-zero to hide the commmit and it parent.
*/
git_revwalk_hide_cb :: #type (commit_id: *git_oid, payload: *void) -> s32 #c_call;

/**
* Adds, changes or removes a callback function to hide a commit and its parents
*
* @param walk the revision walker
* @param hide_cb  callback function to hide a commit and its parents
* @param payload  data payload to be passed to callback function
* @return 0 or an error code.
*/
git_revwalk_add_hide_cb :: (walk: *git_revwalk, hide_cb: git_revwalk_hide_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Create a new action signature.
*
* Call `git_signature_free()` to free the data.
*
* Note: angle brackets ('<' and '>') characters are not allowed
* to be used in either the `name` or the `email` parameter.
*
* @param out new signature, in case of error NULL
* @param name name of the person
* @param email email of the person
* @param time time (in seconds from epoch) when the action happened
* @param offset timezone offset (in minutes) for the time
* @return 0 or an error code
*/
git_signature_new :: (out: **git_signature, name: *u8, email: *u8, time: git_time_t, offset: s32) -> s32 #foreign libgit2;

/**
* Create a new action signature with a timestamp of 'now'.
*
* Call `git_signature_free()` to free the data.
*
* @param out new signature, in case of error NULL
* @param name name of the person
* @param email email of the person
* @return 0 or an error code
*/
git_signature_now :: (out: **git_signature, name: *u8, email: *u8) -> s32 #foreign libgit2;

/**
* Create a new author and/or committer signatures with default
* information based on the configuration and environment variables.
*
* If `author_out` is set, it will be populated with the author
* information. The `GIT_AUTHOR_NAME` and `GIT_AUTHOR_EMAIL`
* environment variables will be honored, and `user.name` and
* `user.email` configuration options will be honored if the
* environment variables are unset. For timestamps, `GIT_AUTHOR_DATE`
* will be used, otherwise the current time will be used.
*
* If `committer_out` is set, it will be populated with the
* committer information. The `GIT_COMMITTER_NAME` and
* `GIT_COMMITTER_EMAIL` environment variables will be honored,
* and `user.name` and `user.email` configuration options will
* be honored if the environment variables are unset. For timestamps,
* `GIT_COMMITTER_DATE` will be used, otherwise the current time will
* be used.
*
* If neither `GIT_AUTHOR_DATE` nor `GIT_COMMITTER_DATE` are set,
* both timestamps will be set to the same time.
*
* It will return `GIT_ENOTFOUND` if either the `user.name` or
* `user.email` are not set and there is no fallback from an environment
* variable. One of `author_out` or `committer_out` must be set.
*
* @param author_out pointer to set the author signature, or NULL
* @param committer_out pointer to set the committer signature, or NULL
* @param repo repository pointer
* @return 0 on success, GIT_ENOTFOUND if config is missing, or error code
*/
git_signature_default_from_env :: (author_out: **git_signature, committer_out: **git_signature, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Create a new action signature with default user and now timestamp.
*
* This looks up the user.name and user.email from the configuration and
* uses the current time as the timestamp, and creates a new signature
* based on that information.  It will return GIT_ENOTFOUND if either the
* user.name or user.email are not set.
*
* Note that these do not examine environment variables, only the
* configuration files. Use `git_signature_default_from_env` to
* consider the environment variables.
*
* @param out new signature
* @param repo repository pointer
* @return 0 on success, GIT_ENOTFOUND if config is missing, or error code
*/
git_signature_default :: (out: **git_signature, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Create a new signature by parsing the given buffer, which is
* expected to be in the format "Real Name <email> timestamp tzoffset",
* where `timestamp` is the number of seconds since the Unix epoch and
* `tzoffset` is the timezone offset in `hhmm` format (note the lack
* of a colon separator).
*
* @param out new signature
* @param buf signature string
* @return 0 on success, GIT_EINVALID if the signature is not parseable, or an error code
*/
git_signature_from_buffer :: (out: **git_signature, buf: *u8) -> s32 #foreign libgit2;

/**
* Create a copy of an existing signature.  All internal strings are also
* duplicated.
*
* Call `git_signature_free()` to free the data.
*
* @param dest pointer where to store the copy
* @param sig signature to duplicate
* @return 0 or an error code
*/
git_signature_dup :: (dest: **git_signature, sig: *git_signature) -> s32 #foreign libgit2;

/**
* Free an existing signature.
*
* Because the signature is not an opaque structure, it is legal to free it
* manually, but be sure to free the "name" and "email" strings in addition
* to the structure itself.
*
* @param sig signature to free
*/
git_signature_free :: (sig: *git_signature) -> void #foreign libgit2;

/**
* Lookup a tag object from the repository.
*
* @param out pointer to the looked up tag
* @param repo the repo to use when locating the tag.
* @param id identity of the tag to locate.
* @return 0 or an error code
*/
git_tag_lookup :: (out: **git_tag, repo: *git_repository, id: *git_oid) -> s32 #foreign libgit2;

/**
* Lookup a tag object from the repository,
* given a prefix of its identifier (short id).
*
* @see git_object_lookup_prefix
*
* @param out pointer to the looked up tag
* @param repo the repo to use when locating the tag.
* @param id identity of the tag to locate.
* @param len the length of the short identifier
* @return 0 or an error code
*/
git_tag_lookup_prefix :: (out: **git_tag, repo: *git_repository, id: *git_oid, len: u64) -> s32 #foreign libgit2;

/**
* Close an open tag
*
* You can no longer use the git_tag pointer after this call.
*
* IMPORTANT: You MUST call this method when you are through with a tag to
* release memory. Failure to do so will cause a memory leak.
*
* @param tag the tag to close
*/
git_tag_free :: (tag: *git_tag) -> void #foreign libgit2;

/**
* Get the id of a tag.
*
* @param tag a previously loaded tag.
* @return object identity for the tag.
*/
git_tag_id :: (tag: *git_tag) -> *git_oid #foreign libgit2;

/**
* Get the repository that contains the tag.
*
* @param tag A previously loaded tag.
* @return Repository that contains this tag.
*/
git_tag_owner :: (tag: *git_tag) -> *git_repository #foreign libgit2;

/**
* Get the tagged object of a tag
*
* This method performs a repository lookup for the
* given object and returns it
*
* @param target_out pointer where to store the target
* @param tag a previously loaded tag.
* @return 0 or an error code
*/
git_tag_target :: (target_out: **git_object, tag: *git_tag) -> s32 #foreign libgit2;

/**
* Get the OID of the tagged object of a tag
*
* @param tag a previously loaded tag.
* @return pointer to the OID
*/
git_tag_target_id :: (tag: *git_tag) -> *git_oid #foreign libgit2;

/**
* Get the type of a tag's tagged object
*
* @param tag a previously loaded tag.
* @return type of the tagged object
*/
git_tag_target_type :: (tag: *git_tag) -> git_object_t #foreign libgit2;

/**
* Get the name of a tag
*
* @param tag a previously loaded tag.
* @return name of the tag
*/
git_tag_name :: (tag: *git_tag) -> *u8 #foreign libgit2;

/**
* Get the tagger (author) of a tag
*
* @param tag a previously loaded tag.
* @return reference to the tag's author or NULL when unspecified
*/
git_tag_tagger :: (tag: *git_tag) -> *git_signature #foreign libgit2;

/**
* Get the message of a tag
*
* @param tag a previously loaded tag.
* @return message of the tag or NULL when unspecified
*/
git_tag_message :: (tag: *git_tag) -> *u8 #foreign libgit2;

/**
* Create a new tag in the repository from an object
*
* A new reference will also be created pointing to
* this tag object. If `force` is true and a reference
* already exists with the given name, it'll be replaced.
*
* The message will not be cleaned up. This can be achieved
* through `git_message_prettify()`.
*
* The tag name will be checked for validity. You must avoid
* the characters '~', '^', ':', '\\', '?', '[', and '*', and the
* sequences ".." and "@{" which have special meaning to revparse.
*
* @param oid Pointer where to store the OID of the
* newly created tag. If the tag already exists, this parameter
* will be the oid of the existing tag, and the function will
* return a GIT_EEXISTS error code.
*
* @param repo Repository where to store the tag
*
* @param tag_name Name for the tag; this name is validated
* for consistency. It should also not conflict with an
* already existing tag name
*
* @param target Object to which this tag points. This object
* must belong to the given `repo`.
*
* @param tagger Signature of the tagger for this tag, and
* of the tagging time
*
* @param message Full message for this tag
*
* @param force Overwrite existing references
*
* @return 0 on success, GIT_EINVALIDSPEC or an error code
*	A tag object is written to the ODB, and a proper reference
*	is written in the /refs/tags folder, pointing to it
*/
git_tag_create :: (oid: *git_oid, repo: *git_repository, tag_name: *u8, target: *git_object, tagger: *git_signature, message: *u8, force: s32) -> s32 #foreign libgit2;

/**
* Create a new tag in the object database pointing to a git_object
*
* The message will not be cleaned up. This can be achieved
* through `git_message_prettify()`.
*
* @param oid Pointer where to store the OID of the
* newly created tag
*
* @param repo Repository where to store the tag
*
* @param tag_name Name for the tag
*
* @param target Object to which this tag points. This object
* must belong to the given `repo`.
*
* @param tagger Signature of the tagger for this tag, and
* of the tagging time
*
* @param message Full message for this tag
*
* @return 0 on success or an error code
*/
git_tag_annotation_create :: (oid: *git_oid, repo: *git_repository, tag_name: *u8, target: *git_object, tagger: *git_signature, message: *u8) -> s32 #foreign libgit2;

/**
* Create a new tag in the repository from a buffer
*
* @param oid Pointer where to store the OID of the newly created tag
* @param repo Repository where to store the tag
* @param buffer Raw tag data
* @param force Overwrite existing tags
* @return 0 on success; error code otherwise
*/
git_tag_create_from_buffer :: (oid: *git_oid, repo: *git_repository, buffer: *u8, force: s32) -> s32 #foreign libgit2;

/**
* Create a new lightweight tag pointing at a target object
*
* A new direct reference will be created pointing to
* this target object. If `force` is true and a reference
* already exists with the given name, it'll be replaced.
*
* The tag name will be checked for validity.
* See `git_tag_create()` for rules about valid names.
*
* @param oid Pointer where to store the OID of the provided
* target object. If the tag already exists, this parameter
* will be filled with the oid of the existing pointed object
* and the function will return a GIT_EEXISTS error code.
*
* @param repo Repository where to store the lightweight tag
*
* @param tag_name Name for the tag; this name is validated
* for consistency. It should also not conflict with an
* already existing tag name
*
* @param target Object to which this tag points. This object
* must belong to the given `repo`.
*
* @param force Overwrite existing references
*
* @return 0 on success, GIT_EINVALIDSPEC or an error code
*	A proper reference is written in the /refs/tags folder,
* pointing to the provided target object
*/
git_tag_create_lightweight :: (oid: *git_oid, repo: *git_repository, tag_name: *u8, target: *git_object, force: s32) -> s32 #foreign libgit2;

/**
* Delete an existing tag reference.
*
* The tag name will be checked for validity.
* See `git_tag_create()` for rules about valid names.
*
* @param repo Repository where lives the tag
*
* @param tag_name Name of the tag to be deleted;
* this name is validated for consistency.
*
* @return 0 on success, GIT_EINVALIDSPEC or an error code
*/
git_tag_delete :: (repo: *git_repository, tag_name: *u8) -> s32 #foreign libgit2;

/**
* Fill a list with all the tags in the Repository
*
* The string array will be filled with the names of the
* matching tags; these values are owned by the user and
* should be free'd manually when no longer needed, using
* `git_strarray_free`.
*
* @param tag_names Pointer to a git_strarray structure where
*		the tag names will be stored
* @param repo Repository where to find the tags
* @return 0 or an error code
*/
git_tag_list :: (tag_names: *git_strarray, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Fill a list with all the tags in the Repository
* which name match a defined pattern
*
* If an empty pattern is provided, all the tags
* will be returned.
*
* The string array will be filled with the names of the
* matching tags; these values are owned by the user and
* should be free'd manually when no longer needed, using
* `git_strarray_free`.
*
* @param tag_names Pointer to a git_strarray structure where
*		the tag names will be stored
* @param pattern Standard fnmatch pattern
* @param repo Repository where to find the tags
* @return 0 or an error code
*/
git_tag_list_match :: (tag_names: *git_strarray, pattern: *u8, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Callback used to iterate over tag names
*
* @see git_tag_foreach
*
* @param name The tag name
* @param oid The tag's OID
* @param payload Payload passed to git_tag_foreach
* @return non-zero to terminate the iteration
*/
git_tag_foreach_cb :: #type (name: *u8, oid: *git_oid, payload: *void) -> s32 #c_call;

/**
* Call callback `cb' for each tag in the repository
*
* @param repo Repository
* @param callback Callback function
* @param payload Pointer to callback data (optional)
* @return 0 on success or an error code
*/
git_tag_foreach :: (repo: *git_repository, callback: git_tag_foreach_cb, payload: *void) -> s32 #foreign libgit2;

/**
* Recursively peel a tag until a non tag git_object is found
*
* The retrieved `tag_target` object is owned by the repository
* and should be closed with the `git_object_free` method.
*
* @param tag_target_out Pointer to the peeled git_object
* @param tag The tag to be processed
* @return 0 or an error code
*/
git_tag_peel :: (tag_target_out: **git_object, tag: *git_tag) -> s32 #foreign libgit2;

/**
* Create an in-memory copy of a tag. The copy must be explicitly
* free'd or it will leak.
*
* @param out Pointer to store the copy of the tag
* @param source Original tag to copy
* @return 0
*/
git_tag_dup :: (out: **git_tag, source: *git_tag) -> s32 #foreign libgit2;

/**
* Determine whether a tag name is valid, meaning that (when prefixed
* with `refs/tags/`) that it is a valid reference name, and that any
* additional tag name restrictions are imposed (eg, it cannot start
* with a `-`).
*
* @param valid output pointer to set with validity of given tag name
* @param name a tag name to test
* @return 0 on success or an error code
*/
git_tag_name_is_valid :: (valid: *s32, name: *u8) -> s32 #foreign libgit2;

/**
* Create a new transaction object
*
* This does not lock anything, but sets up the transaction object to
* know from which repository to lock.
*
* @param out the resulting transaction
* @param repo the repository in which to lock
* @return 0 or an error code
*/
git_transaction_new :: (out: **git_transaction, repo: *git_repository) -> s32 #foreign libgit2;

/**
* Lock a reference
*
* Lock the specified reference. This is the first step to updating a
* reference.
*
* @param tx the transaction
* @param refname the reference to lock
* @return 0 or an error message
*/
git_transaction_lock_ref :: (tx: *git_transaction, refname: *u8) -> s32 #foreign libgit2;

/**
* Set the target of a reference
*
* Set the target of the specified reference. This reference must be
* locked.
*
* @param tx the transaction
* @param refname reference to update
* @param target target to set the reference to
* @param sig signature to use in the reflog; pass NULL to read the identity from the config
* @param msg message to use in the reflog
* @return 0, GIT_ENOTFOUND if the reference is not among the locked ones, or an error code
*/
git_transaction_set_target :: (tx: *git_transaction, refname: *u8, target: *git_oid, sig: *git_signature, msg: *u8) -> s32 #foreign libgit2;

/**
* Set the target of a reference
*
* Set the target of the specified reference. This reference must be
* locked.
*
* @param tx the transaction
* @param refname reference to update
* @param target target to set the reference to
* @param sig signature to use in the reflog; pass NULL to read the identity from the config
* @param msg message to use in the reflog
* @return 0, GIT_ENOTFOUND if the reference is not among the locked ones, or an error code
*/
git_transaction_set_symbolic_target :: (tx: *git_transaction, refname: *u8, target: *u8, sig: *git_signature, msg: *u8) -> s32 #foreign libgit2;

/**
* Set the reflog of a reference
*
* Set the specified reference's reflog. If this is combined with
* setting the target, that update won't be written to the reflog.
*
* @param tx the transaction
* @param refname the reference whose reflog to set
* @param reflog the reflog as it should be written out
* @return 0, GIT_ENOTFOUND if the reference is not among the locked ones, or an error code
*/
git_transaction_set_reflog :: (tx: *git_transaction, refname: *u8, reflog: *git_reflog) -> s32 #foreign libgit2;

/**
* Remove a reference
*
* @param tx the transaction
* @param refname the reference to remove
* @return 0, GIT_ENOTFOUND if the reference is not among the locked ones, or an error code
*/
git_transaction_remove :: (tx: *git_transaction, refname: *u8) -> s32 #foreign libgit2;

/**
* Commit the changes from the transaction
*
* Perform the changes that have been queued. The updates will be made
* one by one, and the first failure will stop the processing.
*
* @param tx the transaction
* @return 0 or an error code
*/
git_transaction_commit :: (tx: *git_transaction) -> s32 #foreign libgit2;

/**
* Free the resources allocated by this transaction
*
* If any references remain locked, they will be unlocked without any
* changes made to them.
*
* @param tx the transaction
*/
git_transaction_free :: (tx: *git_transaction) -> void #foreign libgit2;

#scope_file

#if OS == .WINDOWS {
    libgit2  :: #library "windows/git2";
    winhttp  :: #library,system,link_always "winhttp";
    rpcrt4   :: #library,system,link_always "rpcrt4";
    crypt32  :: #library,system,link_always "crypt32";
    ws2_32   :: #library,system,link_always "ws2_32";
    advapi32 :: #library,system,link_always "advapi32";
    ole32    :: #library,system,link_always "ole32";
    uuid     :: #library,system,link_always "uuid";
    oldnames :: #library,system,link_always "oldnames";
} else #if OS == .LINUX {
    libgit2   :: #library "linux/libgit2";
    pthread   :: #library,system,link_always "libpthread";
    z         :: #library,system,link_always "libz";
    ssl       :: #library,system,link_always "libssl";
    crypto    :: #library,system,link_always "libcrypto";
} else #if OS == .MACOS {
    libgit2   :: #library "macos/libgit2";
    iconv     :: #library,system,link_always "libiconv";
    z         :: #library,system,link_always "libz";
}
