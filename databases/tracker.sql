

users (
  `torrent_pass` varchar(32) NOT NULL,
  `torrent_pass_version` int(11) NOT NULL DEFAULT 0,
  `can_leech` tinyint(4) NOT NULL DEFAULT 1,
  `downloaded` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `uploaded` bigint(20) UNSIGNED NOT NULL DEFAULT 0,
  `download_multiplier` float NOT NULL DEFAULT 1,
  `upload_multiplier` float NOT NULL DEFAULT 1,
 ) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;


torrents(
  `info_hash` binary(20) NOT NULL,
  `leechers` int(11) NOT NULL DEFAULT 0,
  `seeders` int(11) NOT NULL DEFAULT 0,
  `completed` int(11) NOT NULL DEFAULT 0,
  `flags` int(11) NOT NULL DEFAULT 0,
  `mtime` int(11) NOT NULL,
  `ctime` int(11) NOT NULL,
  `download_multiplier` float NOT NULL DEFAULT 1,
  `upload_multiplier` float NOT NULL DEFAULT 1
) ENGINE=InnoDB DEFAULT CHARSET=latin1 COLLATE=latin1_swedish_ci;

--
-- Indexes for table `users`
--
ALTER TABLE `users`
  ADD PRIMARY KEY (`id`);


ALTER TABLE `torrents`
  ADD PRIMARY KEY (`fid`),
  ADD UNIQUE KEY `info_hash` (`info_hash`),
  ADD KEY `info_hash_2` (`info_hash`);


ALTER TABLE `users`
  MODIFY `id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `xbt_files`
--
ALTER TABLE `torrents`
  MODIFY `fid` int(11) NOT NULL AUTO_INCREMENT;
COMMIT;
