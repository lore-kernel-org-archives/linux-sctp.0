Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795978840;
	b=1StV+oMVT+HCO46AuCI79DZQhxJBkyvWLo2CrEylm8qHjwwd5nh+pYHISB/YZxS7JgOX
	 7gWqr5ZFDj84/LKHW/e8QPqSEm2+JcF+2A0d30G5RwY9byW1nav5cst3pBufmob1lZLFa
	 CH3LidkdWL76QH2XRZ/0i3b/zqCN+/zPOQAFsX4cinZv9Qo8lBicH9SdOKTGce0xO4mJX
	 m2dD6JfANlOfpq36/RXfu4SlJfJF4rFhijFn/ZkH5UYMHJaL9TPKe30syHxUBl0KyiWdZ
	 XccVTOJmmgLZJhN8ww4LG6QMPoijkWdH+7/kggM22ZXA7Ary7G+cF5iJc930OxMOBfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795978840;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=hYibpQi7NVd2VtSj/UwwamCpQsvxCqpg+kc0fDOVv8c=;
	b=5lLi2/83eNIxvl4ZNZlWPffMFWkuNxl6g42Eqs5193GIdN7af7tiO2NWGTjN7NK/R3fD
	 z+ZaqfNvKKdl+N8bkhpUqkKA8G9Yy4cWVl4cdjaiUGVG0kr6VXKHumxBXty9viSPATtTw
	 5r+l10/Ay7qFwjKx0kNouaSbwS1qtmdG3cj60jmlDlwxJSt0C8TppACwz3F+6wW1YuIV+
	 8+7UoQYbyMZEuwOcImOu2OV0InXdL/lgTzLVuR6iLr0YUS83yrtanDfqGwir3z7tuGz8e
	 7WC5qnbne076aLWCE2JvltaJ7U44wPlmu+5u4njTep+idIn22Win445mAJPeDCc4r2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UeoSkDjO;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CC21B606A31C;
	Sun, 29 Nov 2026 19:00:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UeoSkDjO
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 605251F00897;
	Sun, 29 Nov 2026 19:00:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1795978840;
	bh=hYibpQi7NVd2VtSj/UwwamCpQsvxCqpg+kc0fDOVv8c=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UeoSkDjOv6vxC/CD5g/D5wFB9DuFZXZnZGUJJyoO9MhWujTGvXmun0TNY3VnZP3VN
	 zSu8u5MvWQb4qhlKG/BnR9QTnDrpAeAVLE21fvmQvfw/0NiXX+a50f56WNYeQsixfB
	 mAzipj9tkrV03kZ323bal9/QhwHwD0Y54+/H/OEX8PxUftruvMYAo83iSWszOInTDv
	 l7GFa6gUyR4CVe/4eAPbivDTHPLBhep6iz68FLAwZvmGKj6MWFMyxBMuvo7o+iigya
	 6Gm2xed83POGscv8mHN+ydoUzjxNaahaDSDhF+TQThIMpaqH95fLd+Aceh6yA+iuEh
	 mGUyFK+IRRl2g==
From: Sasha Levin <sashal@kernel.org>
To: stable@vger.kernel.org
Cc: Sasha Levin <sashal@kernel.org>,
	Xin Long <lucien.xin@gmail.com>,
	Marcelo Ricardo Leitner <marcelo.leitner@gmail.com>,
	linux-sctp@vger.kernel.org,
	netdev@vger.kernel.org,
	Dickson Wu via B4 Relay <devnull+dickson.wu.certik.com@kernel.org>,
	Dickson Wu <dickson.wu@certik.com>
Subject: Re: [PATCH 5.15.y 0/3] sctp: validate the cached INIT in COOKIE_ECHO
Date: Sun, 29 Nov 2026 13:59:55 -0500
Message-ID: <2026-11-28-1-daily-reply-0028@kernel.org>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261127-so4-sctp-515-v1-0-bbee1a6af200@certik.com>
References: <20261127-so4-sctp-515-v1-0-bbee1a6af200@certik.com>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

> 6.1.y and newer already have these three fixes. 5.15.y keeps the
> cached INIT in peer_init[] and tests sctp_sk()->hmac instead of

Queued the series for 5.15, thanks.

-- 
Thanks,
Sasha
