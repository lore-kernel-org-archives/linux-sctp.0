Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798658396;
	b=hPSisvIWFrsJ/MfYKy39ROpTRiLqf4cnPLZ69wi4z5UB0yF6svyYx9qm/ZYQTGU2q55k
	 7Bo9sNMXI86snTMgnEfjm0l9HDwZ81vGSzqhZnjPE7KsBF50r4ZgXZozlxHhc/Oyd8VXq
	 mWHYWvYehPvDecfJtr0CfAymCkuj1X02bJrI+kGOhGoifBIh3GhSu5p8JYGXxkYep8Mdx
	 II1/kwfX0U14zDo37tPWaF+0izJ0rQz6eyvHfaCtjYQ9ewoMMJlaX8Gw5X0s484P3SLk0
	 453rcG5kJ+y3aevhHB8Gp3qt5CMX1+kYaDSqsJEhZWVBvf7EK7O9Qu7dvLBUDB+ZA+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798658396;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=yCY9OEbQdpffpLJ12oyWo/agLyobOOYIDBds+pyz8bI=;
	b=3XaKrz3aBF3r3YA5owfnhjY8IoUBkXaJdw4Z3PtKbbv24gTqUtVHWlAfNg7ULdbjfKZL
	 Y2S6fhKAsv1/wureGpfNiEbcErEmfk0piHYM56bZyH6BKINw2R5QFgrjmdYK8xSPktkiE
	 Rhk8n+3LrtgfbD1MQ7lZPhdqJEqPGTbCILVML4Z6QpPcbzxWVKB8UuTj6ocSdP/NOuJBg
	 VMvn0nYwXeIwOmEh8SvL1GHQlotSMyW9Ipp/jyVjs0GckHvW5v7PpAom196Fucei5fkPH
	 L3LbiRbKS8Ax3gwNe7dSo+ydKXK3JIBDmP0xqqD5C480C7yfO7R5HZIkZGCbleuZx8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoaiPRMt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7CDB606A31F;
	Wed, 30 Dec 2026 19:19:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=RoaiPRMt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 7D74D1F000DA;
	Wed, 30 Dec 2026 19:19:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798658395;
	bh=yCY9OEbQdpffpLJ12oyWo/agLyobOOYIDBds+pyz8bI=;
	h=Date:From:To:Cc:Subject:In-Reply-To:References;
	b=RoaiPRMtob9IHv3lNi7unMEZaNqE3XXt/agYm9C3fsnQFdJ4wrefpO03jstctx11b
	 kUipal0IvmX9AV105Lzz9Tna8u28s38vusnb0vzW0HltFUSnBYsyNIt0IjfZFriEoS
	 kUryhdKqm3aNuDuzP73ju5rxKcLPEzhOWNGWzNw78WRvP1sqWNz6fNkieyR/PEj7w6
	 RMWbML0qP27km8F4qRWEl0Iavv0+q7m3t4UQarAT/XzRl2OL8g3Agl1RcCk0BSm6lk
	 Y0SHae9PR41J3HgWOKgtk1SnfkERufHHxai6UQ6wumPptInkYKbN+LLEIVZzKKg79K
	 1b1Jj8XBtYvVQ==
Date: Wed, 30 Dec 2026 11:19:54 -0800
From: Jakub Kicinski <kuba@kernel.org>
To: Xin Long <lucien.xin@gmail.com>
Cc: Zhenwen Liang <zhenwenliang@google.com>, linux-sctp@vger.kernel.org,
 netdev@vger.kernel.org, Marcelo Ricardo Leitner
 <marcelo.leitner@gmail.com>, "David S. Miller" <davem@davemloft.net>, Eric
 Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>, Willem de
 Bruijn <willemb@google.com>, Simon Horman <horms@kernel.org>
Subject: Re: [PATCH net] sctp: wake all asoc waiters when the association is
 freed
Message-ID: <20261230111954.1b6539d4@kernel.org>
In-Reply-To: <20261223012403.3843534-1-zhenwenliang@google.com>
References: <20261223012403.3843534-1-zhenwenliang@google.com>
X-Mailing-List: linux-sctp@vger.kernel.org
List-Id: <linux-sctp.vger.kernel.org>
List-Post: <mailto:linux-sctp@vger.kernel.org>
List-Help: <mailto:linux-sctp+help@vger.kernel.org>
List-Subscribe: <mailto:linux-sctp+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-sctp+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-sctp+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit

On Wed, 23 Dec 2026 01:24:03 +0000 Zhenwen Liang wrote:
> Senders blocked in sctp_wait_for_sndbuf() sleep exclusively on
> asoc->wait. When the peer aborts, sctp_cmd_new_state() wakes only one of
> them, and sctp_association_free() then removes the asoc from ep->asocs,
> so the write space wakeups from sctp_wfree() no longer reach it. The
> other senders sleep until a signal arrives.

Hi Xin Long, is this one on your todo list?
